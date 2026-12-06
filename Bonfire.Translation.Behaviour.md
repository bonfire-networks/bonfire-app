# `Bonfire.Translation.Behaviour`
[🔗](https://github.com/bonfire-networks/bonfire_translation/blob/main/lib/translation_behaviour.ex#L1)

Behaviour for translation adapters.

Adapters must implement these callbacks to provide translation services.
All language codes should be normalized to lowercase ISO 639-1 format (e.g., "en", "fr", "de").

## Usage

To create a translation adapter, implement this behaviour:

    defmodule MyApp.Translation.MyAdapter do
      @behaviour Bonfire.Translation.Behaviour

      @impl true
      def translate(text, source_lang, target_lang, opts) do
        # ...
      end

      # ... other callbacks
    end

# `available?`
*optional* 

```elixir
@callback available?(opts :: keyword()) :: boolean()
```

Checks if the translation service is available and configured.

# `detect_language`
*optional* 

```elixir
@callback detect_language(text :: String.t(), opts :: keyword()) ::
  {:ok, %{language: String.t(), confidence: float()}} | {:error, term()}
```

Detects the language of the given text.
Returns the detected language code and confidence score (0.0 to 1.0).

# `supported_languages`
*optional* 

```elixir
@callback supported_languages(opts :: keyword()) ::
  {:ok, [%{code: String.t(), name: String.t(), targets: [String.t()]}]}
  | {:error, term()}
```

Returns list of supported languages with their available target languages.

# `supports_pair?`
*optional* 

```elixir
@callback supports_pair?(
  source_lang :: String.t(),
  target_lang :: String.t(),
  opts :: keyword()
) ::
  boolean()
```

Checks if translation between source and target language is supported.

# `translate`
*optional* 

```elixir
@callback translate(text :: String.t(), target_lang :: String.t(), opts :: keyword()) ::
  {:ok, String.t()} | {:error, term()}
```

Translates text to the target language, auto-detecting the source language.

# `translate`

```elixir
@callback translate(
  text :: String.t(),
  source_lang :: String.t() | nil,
  target_lang :: String.t(),
  opts :: keyword()
) :: {:ok, String.t()} | {:error, term()}
```

Translates text from source language to target language.
Pass `nil` as source_lang to auto-detect.

# `translate_batch`
*optional* 

```elixir
@callback translate_batch(
  texts :: [String.t()],
  source_lang :: String.t() | nil,
  target_lang :: String.t(),
  opts :: keyword()
) :: {:ok, [String.t()]} | {:error, term()}
```

Translates multiple texts at once. More efficient for batch operations.

# `translation_adapter`
*optional* 

```elixir
@callback translation_adapter() :: atom()
```

Declares a translation adapter module

# `modules`

Returns all registered translation adapter modules.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
