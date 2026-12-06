# `Forecastr.Renderer.ASCII`
[🔗](https://github.com/bonfire-networks/forecastr/blob/main/lib/forecastr/renderer/ascii.ex#L1)

ASCII renderer
Render weather ASCII art

# `output_type`

```elixir
@type output_type() :: :ansi | :png | :ascii | :html
```

# `weather`

```elixir
@type weather() :: map()
```

# `append_reset_colours`

# `append_weather_info`

# `ascii_for`

```elixir
@spec ascii_for(String.t() | atom(), atom()) :: String.t()
```

# `render`

```elixir
@spec render(weather(), output_type(), units :: atom()) :: list()
```

Render today weather condition or five days weather condition

# `table`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
