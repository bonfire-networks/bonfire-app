# `ActivityPub.MRF.KeywordMatcher.Prepared`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/mrf/keyword_matcher_prepared.ex#L3)

Some content's visible text, ready for `ActivityPub.MRF.KeywordMatcher.match?/3`: each field's text (HTML left out, entities decoded) and its folded versions (look-alike characters folded). Built once by `ActivityPub.MRF.KeywordMatcher.prepare/2`, so content checked against several lists is read and folded once.

# `t`

```elixir
@type t() :: %ActivityPub.MRF.KeywordMatcher.Prepared{
  folded: [String.t()],
  texts: [String.t()]
}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
