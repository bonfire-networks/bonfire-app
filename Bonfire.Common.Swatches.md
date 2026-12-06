# `Bonfire.Common.Swatches`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/swatches.ex#L1)

A fixed set of named colours (Tailwind's 17 hues), for what has one colour out of a few rather than any colour: a topic, a group or a label.

What is stored is the name (eg. `"violet"`). The CSS class of the same name (`class/1`, eg. `topic-violet`, in `bonfire_ui_common/assets/css/topic_swatches.css`) sets the colours to use for it in light and dark themes (`--topic-ink`, `--topic-wash`).

# `class`

The CSS class that sets the colours of a swatch, or nil if it is not one.

    iex> class("violet")
    "topic-violet"

# `from_seed`

A swatch picked from a seed (eg. an object's id), the same one every time.

# `names`

The names of the swatches, in the order a picker shows them.

# `normalize`

The swatch name as a string, or nil if it is not one of the set.

    iex> normalize(:violet)
    "violet"

    iex> normalize("beige")
    nil

# `valid?`

Whether this is the name of a swatch.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
