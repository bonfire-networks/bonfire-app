# `ActivityPub.MRF.KeywordMatcher`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/mrf/keyword_matcher.ex#L3)

Matches a list of keywords against the visible text of some content: HTML tags are left out and entities decoded, case doesn't matter.

A keyword matches a whole word (or phrase): `spam` matches "Spam!" and "#spam" but not "spammer" or "antispam". A `*` at either end lets it run into a longer word on that side: `spam*` matches "spammer", `*spam` matches "antispam", `*spam*` matches anywhere. A word boundary is a character that is not a letter, a digit or `_`, so a keyword may start or end with punctuation (`#tag`, `wow!`).

Look-alike characters and invisible ones are folded with `ExConfusables` before matching too, unless `confusables: false` is given. `Regex` keywords are matched as they are, against the text and its folded form.

Compile a list once with `compile/1` and match many times with `match?/3`.

# `compiled`

```elixir
@type compiled() :: t() | nil
```

# `t`

```elixir
@type t() :: %ActivityPub.MRF.KeywordMatcher{
  regex: Regex.t() | nil,
  regexes: [Regex.t()]
}
```

# `compile`

```elixir
@spec compile(list() | nil) :: compiled()
```

Compiles a list of keywords (strings, or `Regex` structs), returning `nil` when there is nothing to match

# `match?`

```elixir
@spec match?(
  compiled(),
  list() | ActivityPub.MRF.KeywordMatcher.Prepared.t(),
  keyword()
) :: boolean()
```

Whether the compiled keywords match `fields`: raw fields (as for `prepare/2`), or text already read by `prepare/2`.

Options: `confusables: false` to skip folding look-alike characters.

# `prepare`

```elixir
@spec prepare(list(), keyword()) :: ActivityPub.MRF.KeywordMatcher.Prepared.t()
```

Reads `fields` once for `match?/3`: each one's visible text, and its folded versions unless `confusables: false`. Each field is HTML, a `LazyHTML` document already parsed by the caller, or `nil`. Worth it when the same content is matched against more than one list.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
