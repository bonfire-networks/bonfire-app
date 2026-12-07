# `Entrepot.Rechunk`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/rechunk.ex#L1)

Re-chunks a stream of binaries into chunks of at least `size` bytes (the last one may be shorter).

S3 parts must be at least 5 MiB (but the last), while a body stream gives much smaller chunks.

It is lazy: it holds `size` bytes plus one source chunk. A source that raises while it is read raises out of the result after the chunks before it, so a halt is never taken for a whole body.

# `chunks`

```elixir
@spec chunks(Enumerable.t(), pos_integer()) :: Enumerable.t()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
