# `Bonfire.Files.UriFetcher`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/uri_fetcher.ex#L1)

The `:entrepot, :uri_fetcher` of Bonfire: fetches the body of a `%URI{}` through `Bonfire.Common.HTTP`, which refuses a private or loopback host (unless allowlisted in `:ssrf_allow_hosts`) on every hop, caps the body size, and here follows a few redirects.

`fetch_to_file/3` is the fetch of an upload: it streams the body to a file, and stops as soon as the response headers or the first bytes show the file would be refused.

# `cap`

The most bytes a fetch for this definition reads: its max file size (the largest of all definitions for `nil`), within the global body limit.

# `deadline`

The time the whole download of a file of at most `max_size` bytes may take, in milliseconds: a base (`:remote_fetch_deadline_base`) plus the time `max_size` takes at the minimum rate (`:remote_fetch_min_rate`, bytes per second). A server that sends a chunk just often enough not to time out cannot hold a fetch longer than this.

# `fetch_to_file`

Downloads `uri` to the file at `path`, as far as its checks allow, and returns `{:ok, path}`, or `{:error, reason}` with no file left.

`definition` is the uploader the file is for (its allowed types and max size apply), or `nil` when it is chosen after the download from the type found in the bytes: the types and the largest size of all of them apply until the first bytes tell, and then the chosen one's.

The checks, in order:

- at the response headers (see `Bonfire.Files.RemoteChecks.check_headers/3`): the status, the Content-Type and the declared size. A refusal closes the connection before any of the body is read, and no file is created.
- once the first bytes are written (the `:remote_sniff_bytes` config), or the body has ended if it is shorter (see `Bonfire.Files.RemoteChecks.sniff/2`): the type found in the bytes, and the pixels an image declares.
- all along: the size so far, against the definition's max size and the global limit of `Bonfire.Common.HTTP.max_body_bytes/0`, and the total time (see `deadline/1`).

A connection that drops or goes quiet before the headers is retried the same way. A body that ends incomplete (the connection closed or went quiet before it was whole) is never taken for a whole one: the file is removed and the whole fetch is tried once more, in the time that is left of the deadline (it is not reset), and a second failure is the error. A refusal (of the headers, of the first bytes, of the size) and the deadline itself are not retried.

These checks save bandwidth and time and do not replace those on the whole file once it is downloaded, as a server can say anything in its headers.

# `longest_deadline`

The most any fetch can take, in milliseconds: `deadline/1` for the largest file of any definition.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
