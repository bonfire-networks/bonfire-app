# `Bonfire.Social.Acts.Activity`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/acts/activity_act.ex#L1)

An Act (as specified by `Bonfire.Epics`) that translates creates an activity for a object (eg. post) or changeset.

Act Options:
  * `on` - key in assigns to find the object, default: `:post`
  * `verb` - indicates what kind of activity we're creating, default: `:create`
  * `current_user` - self explanatory

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
