# `Entrepot`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/entrepot.ex#L1)

Minimal, composable file upload, storage, and streamed data migrations for Elixir apps, flexibly and with minimal dependencies.

[![hex package](https://img.shields.io/hexpm/v/entrepot.svg)](https://hex.pm/packages/entrepot)
[![CI status](https://github.com/bonfire-networks/entrepot/workflows/CI/badge.svg)](https://github.com/bonfire-networks/entrepot/actions)

:warning: Although it's been used in production for a few years without issue, Entrepôt is still in development. Accepting file uploads introduces specific security vulnerabilities. Use at your own risk.

## Concepts

Entrepôt intentionally strips file storage logic down to its most composable parts and lets you decide how you want to use them. These components are: [storage](#storage), [upload](#upload), [locator](#locator), and optionally, [uploader](#uploader), which provides a more ergonomic API for the other 3.

Versions and transforms are optional, explicit building blocks: [LocalFile](#localfile), [Transform](#transform) and [Versions](#versions). Nothing runs unless you call them. No tool or library is required unless you use a transform that needs it. Entrepôt is still agnostic about validations and the rest. Most of the convenience offered by other libraries around these features comes at the cost of locking in dependence on specific tools and hiding complexity. Entrepôt puts a premium on simplicity and explicitness.

So what does it do? Here's a theoretical example of a use case with an Ecto<sup>1</sup> schema, which stores the file retrieved from a URL, along with some additional metadata:

```
  def create_attachment(upload, user) do
    Multi.new()
    |> Multi.run(:upload, fn _, _ ->
      YourStorage.put(upload, prefix: :crypto.hash(:md5, [user.id, url]) |> Base.encode16())
    end)
    |> Multi.insert(:attachment, fn %{upload: file_id} ->
      %Attachment{file_data: Locator.new!(id: file_id, storage: YourStorage, metadata: %{type: "document"})
    end)
    |> Repo.transaction()
  end
```

Then to access the file:

```
%Attachment{file_data: file} = attachment

{:ok, contents} = Disk.read(file.id)
```

<sup>1</sup> *See [integrations](#integrations) for streamlined use with Ecto.*

### Storage

A "storage" is a [behaviour](https://elixirschool.com/en/lessons/advanced/behaviours/) that implements the following "file-like" callbacks:

* read
* put
* delete

Implementing your own storage is as easy as creating a module that quacks this way. Each callback should accept an optional list of options as the last arg. Which options are supported is up to the module that implements the callbacks.

### Upload

Upload is a [protocol](https://elixir-lang.org/getting-started/protocols.html) consisting of the following two functions:

* contents
* name

A storage uses this interface to figure how to extract the file data from a given struct and how to identify it. See `Entrepot.Locator` for an example of how this protocol can be implemented.

### Locator

Locators are the mediators between storages and uploads. They represent where an uploaded file was stored so it can be retrieved. They contain a unique id, the name of the storage to which the file was uploaded, and a map of user defined metadata.

Locator also implements the upload protocol, which means moving a file from one storage to another is straightforward, and very useful for "promoting" a file from temporary (e.g. Disk) to permanent (e.g. S3) storage<sup>2</sup>:

```
old_file_data = %Locator{id: "/path/to/file.jpg", storage: Disk, metadata: %{}}
{:ok, new_id} = S3.put(old_file_data)`
```

Note: always remember to take care of cleaning up the old file as Entrepot *never* automatically removes files:

`Disk.delete(old_file_data.id)`

### Uploader

This helper was added in order to support DRYing up storage access. In most apps, there are certain types of assets that will be uploaded and handled in a similar, if not the same way, if only when it comes to where they are stored. You can `use` the uploader to codify the handling for specific types of assets.

```
defmodule AvatarUploader do
  use Entrepot.Uploader, storages: [cache: Disk, store: S3]

  def build_options(upload, :cache, opts) do
    Keyword.put(opts, :prefix, "cache/#{Date.utc_today()}")
  end

  def build_options(upload, :store, opts) do
    opts
    |> Keyword.put(:prefix, "users/#{opts[:user_id]}/avatar")
    |> Keyword.drop([:user_id])
  end

  def build_metadata(upload, :store, _), do: [uploaded_at: DateTime.utc_now()]
end
```

Then you can get the files where they need to be without constructing all the options everywhere they might be uploaded: `AvatarUploader.store(upload, :store, user_id: 1)`

Note: as this example demonstrates, the function can receive arbitrary data and use it to customize how it builds the storage options before they are passed on.

### LocalFile

`Entrepot.LocalFile` is a file on the local disk that a transform reads, and may replace with a new one. It has three fields: `path`, `file_name` and `is_tempfile?`.

- `LocalFile.new/1` takes a path, or a map with `path` and `filename` (as `Plug.Upload` has). It gives `{:ok, file}`, or `{:error, :invalid_file_path}` when nothing is at the path.
- `LocalFile.temp_path/2` gives a new path in the temp dir for a file to be written to. It takes an extension, or a `LocalFile` whose extension it copies.
- Option `tmp_dir`: the directory for `temp_path/2`. The default is the system's temp dir.

### Transform

`Entrepot.Transform.apply/4` runs one transform on a `LocalFile` and gives `{:ok, file}`, `{:ok, nil}` or `{:error, reason}`. A transform is one of:

- `:noaction`: the file as it is.
- `:skip`: no file.
- A function `fn version, file -> {:ok, file} end`, optionally paired with a function that gives the extension of the file it makes.
- `{executable, args}` or `{executable, args, extension}`: runs a command. `args` is a list, or `fn input, output -> list end`. A string of arguments is an error: `{:error, {:string_args_not_supported, executable}}`.
- `{module, function, args}`: calls `module.function(input_path, ...args)`, for a tool that is an Elixir library. The module comes from your code.

Errors:

- `{:error, {:missing_executable, tool}}`: the executable, module or function is not there.
- `{:error, {:exit_status, status, output}}`: a command failed. The output is its last lines.

Options:

- `tool_available?`: a boolean, or a function that takes the executable's name or the module and gives a boolean. It replaces the default check.
- `error_lines`: how many lines of a failed command's output to keep. The default is 10.
- `runner`: the `Entrepot.Runner` module that runs commands. See below.
- `timeout`: the milliseconds a command has, given to the runner.

### Runner

`Entrepot.Runner` is the behaviour that runs the commands of a `Transform`. It has one callback, `run(command, args, opts)`, which gives one of:

- `{:ok, output}`: the command exited with status 0.
- `{:error, {:exit_status, status, output}}`: it exited with another status. The output is cut to its last `error_lines` lines. `Entrepot.Runner.result/3` builds this, so every runner cuts the same way.
- `{:error, :timeout}`: it ran past `timeout` and was stopped.

The default is `Entrepot.Runners.SystemCmd`, which wraps `System.cmd/3`. It can not stop a command at the timeout, so a command that runs too long keeps running. A runner built on a library that kills the operating system process can.

Set a runner for all calls, or for one call:

```elixir
config :entrepot, :runner, MyApp.MyRunner

Entrepot.Versions.process(versions, file, transform: transform, runner: MyApp.MyRunner)
```

`Versions.process/3` gives the runner its `timeout` when `async` is set.

An example of a runner that stops the command at the timeout, built on [ExCmd](https://hex.pm/packages/ex_cmd). It needs `{:ex_cmd, "~> 0.18"}` in the deps of your app.

```elixir
defmodule MyApp.ExCmdRunner do
  @behaviour Entrepot.Runner

  @impl true
  def run(command, args, opts \\ []) do
    task = Task.async(fn -> collect(command, args) end)

    case Task.yield(task, opts[:timeout] || 15_000) || Task.shutdown(task, :brutal_kill) do
      {:ok, {output, status}} -> Entrepot.Runner.result(output, status, opts)
      {:exit, reason} -> exit(reason)
      nil -> {:error, :timeout}
    end
  end

  # the output comes in chunks, then `{:exit, {:status, code}}` as the last element
  defp collect(command, args) do
    {output, status} =
      [command | args]
      |> ExCmd.stream(stderr: :redirect_to_stdout)
      |> Enum.reduce({[], nil}, fn
        {:exit, {:status, status}}, {output, _} -> {output, status}
        chunk, {output, status} -> {[output | chunk], status}
      end)

    {IO.iodata_to_binary(output), status}
  end
end
```

Set it with `config :entrepot, :runner, MyApp.ExCmdRunner`, or with `runner: MyApp.ExCmdRunner` on a call.

- It kills the process of the command: the task is shut down at the timeout, and ExCmd sends SIGKILL to the process about 1 second after.
- It does not kill the processes that the command started.

### Versions

`Entrepot.Versions` makes versions of a file, such as thumbnails. It stores nothing: you name the results and put them where you want.

- `Versions.process(versions, file, opts)` makes each version of a `LocalFile`. It gives `{:ok, %{version => %{path: path, filename: filename}}}`, or `{:error, [{version, reason}]}`. When one version fails, it removes the temp files of the others.
- `Versions.variant(locator, transform, opts)` makes one version of a stored file. A storage with a local path is read in place. Others are downloaded to a temp file first. It gives `{:ok, file}`, or `{:error, :not_found}` when the file is missing.

Options for `process/3`:

- `transform`: required. A function `fn version, file -> transform end`.
- `file_name`: `fn version, file -> name end`. The default is the file's name without its extension.
- `async`: make the versions in tasks. The default is `false`.
- `timeout`: with `async`, the milliseconds each task has. The default is 15000.
- `spawn`: with `async`, the function that starts a task. The default is `Task.async/1`.
- `runner`: passed to `Transform.apply/4`.
- `tool_available?` and `error_lines`: passed to `Transform.apply/4`.

Options for `variant/3`:

- `version`: the version given to a function transform. The default is `:default`.
- `storage_opts`: the options for the storage's `path` and `read`. The default is `[]`.
- `tool_available?` and `error_lines`: passed to `Transform.apply/4`.

## Built-in Integrations

Entrepôt's module design is intended to make it easy to implement your own custom utilities for handling files in the way you need. However, anticipating the most common use cases, that is facilitated with the following optional modules and add-on library.

There are several implementations some common file storages (including S3/Digital Ocean) and uploads (including `Plug.Upload`).

## Storages

Entrepôt ships with the following storage implementations:

- [Disk](#Disk)
- [S3](#S3)
- [RAM](#RAM)

### Disk

This saves uploaded files to a local disk. It is useful for caching uploads while you validate other data, and/or perform some file processing.

#### configuration

- To set the root directory where files will be stored: `Application.put_env(:entrepot, Entrepot.Storages.Disk, root_dir: "tmp")`

#### options

- `prefix`: This should be a valid system path that will be appended to the root. If it does not exist, Disk will create it.
- `force`: If this option is set to a truthy value, Disk will overwrite any existing file at the derived path. Use with caution!

Options for `stream/2`:

- `stream_opts`: the file modes given to `File.stream!/3`. The default is none.
- `chunk_size`: the size of each chunk in bytes. The default is 512.

`read/2` of a file that does not exist gives `{:error, :not_found}`.

#### notes

Since it is possible for files with the same name to be uploaded multiple times, Disk needs some additional info to uniquely identify the file. Disk _does not_ overwrite files with the same name by default. To ensure an upload can be stored, the combination of the `Upload.name` and `prefix` should be unique.

### S3

This storage uploads files to [AWS's S3](https://aws.amazon.com/s3/) service. It also works with [Digital Ocean Spaces](https://www.digitalocean.com/products/spaces/).

#### configuration

- To set the bucket where files will be stored: `Application.put_env(:entrepot, Entrepot.Storages.S3, bucket: "whatever")`

#### options

- prefix: A string to prepend to the upload's key
- s3_options: Keyword list of option that will passed directly to ex_aws_s3

Options for `stream/2`, passed to the download:

- `chunk_size`
- `max_concurrency`
- `timeout`

`read/2` of an object that does not exist gives `{:error, :not_found}`. Any other error is returned as the ExAws error term.

#### dependencies

Some of the implementations might require further dependencies (currently only [S3](#s3)-compatible storage) that you will also need to add to your project's deps
```
{:ex_aws, "~> 2.0"}
{:ex_aws_s3, "~> 2.0"}
```

### RAM

Uses Elixir's [StringIO](https://hexdocs.pm/elixir/StringIO.html) module to store file contents in memory. Since the "files" are essentially just strings, they will not be persisted and will error if they are read back from a database, for example. However, operations are correspondingly very fast and thus suitable for tests or other temporary file operations.

`stream/2` returns the stream, as the other storages do.

## uploads

There are implementation of the `Entrepot.Upload` protocol for the following modules:

- [URI](#URI)
- [Plug.Upload](#plugupload)

### URI

This is useful for transferring files already hosted elsewhere, for example in cloud storage not controlled by your application, or a [TUS server](https://tus.io/).

You can use it to allow users to post a url string in lieu of downloading and reuploading a file. A Phoenix controller action implementing this feature might look like this:

```
def attach(conn, %{"attachment" => %{"url" => url}}) when url != "" do
  URI.parse(url)
  |> Disk.put(upload)

  # ...redirect, etc
end
```

#### notes

By default the file is fetched with `Entrepot.Fetchers.Httpc` (`:httpc`), which imposes a hard timeout limit of 15 seconds. It does not restrict the target host, the redirects or the size of the body, so replace it if the URLs come from users.

To use another fetcher, implement the `Entrepot.Fetcher` behaviour, whose `fetch(uri, opts)` gives `{:ok, body}` or `{:error, reason}`, and set it:

```
config :entrepot, :uri_fetcher, MyApp.MyFetcher
```

The older `{module, function}` pair, as in `config :entrepot, :uri_fetcher, {MyApp.Fetch, :body}`, still works. The function takes the `%URI{}`.

### Plug.Upload

This supports multi-part form submissions handled by [Plug](https://hexdocs.pm/plug/Plug.Upload.html#content).

## [EntrepôtEcto](https://github.com/bonfire-networks/entrepot_ecto)

There is an external library (because it needs Ecto as a dependency) which provides `Entrepot.Ecto.Type` for Ecto schema fields to easily handle persisting Locator data in your repository.

---

Note: Entrepôt was originally forked from [Capsule](https://github.com/elixir-capsule)

# `add_metadata`

# `add_metadata`

Adds metadata to a Locator.

## Parameters

- `locator`: A `Locator` struct to which metadata will be added.
- `key`: A key for the metadata (when adding a single key-value pair).
- `val`: A value for the metadata (when adding a single key-value pair).
- `data`: A map or keyword list of metadata to be added.

## Returns

- `{:ok, Locator.t()}`: An updated `Locator` struct with the new metadata.
- `{:error, term()}`: The original error tuple if given an error tuple.

## Examples

    Entrepot.add_metadata(%Locator{}, :key, "value")
    #=> {:ok, %Locator{metadata: %{key: "value"}}}

    Entrepot.add_metadata(%Locator{key: "value"}, %{key2: "value2"})
    #=> {:ok,%Locator{metadata: %{key: "value1", key2: "value2"}}}

# `copy`

Copies a file from one storage to another.

## Parameters

- `locator`: A `Locator` struct representing the file to be copied.
- `dest_storage`: The destination storage module.
- `opts`: Optional keyword list of options to be passed to the storage modules. They go to both the source and the destination. `source:` is a keyword list merged over them for the source side only (eg. another bucket or other credentials for an S3 source).

The file is stored under the same id (`prefix:` and `name:` are set from it). The source's metadata is kept, plus `copied_from`.

Between two S3 locations with the same endpoint and credentials (`Entrepot.Storages.S3.clonable?/2`) the copy is made by S3 itself (`S3.clone/3`), with no download. Otherwise the file is streamed through this server, one chunk at a time.

## Returns

- `{:ok, Locator.t()}`: A new `Locator` struct for the copied file.
- `{:error, term()}`: An error tuple if the copy operation fails, including `{:error, :not_found}` for a missing source.

## Raises

- Raises an error if attempting to copy a file to the same storage (other than S3, which can copy between buckets).

## Examples

    Entrepot.copy(%Locator{id: "file.txt", storage: Disk}, S3)
    #=> {:ok,%Locator{id: "file.txt", storage: S3, metadata: %{copied_from: Disk}}}

# `storage!`

Resolves the storage module from a Locator.

## Parameters

- `locator`: A `Locator` struct containing the storage information.

## Returns

- The resolved storage module as an atom.

## Raises

- `InvalidStorage`: If the storage module cannot be resolved.

## Examples

    Entrepot.storage!(%Locator{storage: Disk})
    #=> Disk

    Entrepot.storage!(%Locator{storage: "Elixir.Disk"})
    #=> Disk

---

*Consult [api-reference.md](api-reference.md) for complete listing*
