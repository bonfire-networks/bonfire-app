# `Bonfire.Poll.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/web/poll_live_handler.ex#L1)

# `handle_event`

# `negative_score_info`

# `parse_votes`

Map each rendered form shape to a `[%{choice_id, weight}]` list:

  * weighted_multiple → `votes` indexed map `%{"N" => %{"choice_id"=>..., "weight"=>...}}`
  * single → `vote` is a choice_id string
  * multiple → `vote` is a `%{choice_id => "1"}` map

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
