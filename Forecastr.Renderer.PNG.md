# `Forecastr.Renderer.PNG`
[🔗](https://github.com/bonfire-networks/forecastr/blob/main/lib/forecastr/renderer/png.ex#L1)

PNG renderer
Render from a list of text to PNG

The PNG will be written returned as binary buffer.

# `render`

```elixir
@spec render(map(), units :: atom()) :: map()
```

Render a map coming from the backend

# `render_png`

```elixir
@spec render_png(list(), String.t()) :: map()
```

Render a map with the binary of the PNG and the name of the city from an ascii
and a city name

---

*Consult [api-reference.md](api-reference.md) for complete listing*
