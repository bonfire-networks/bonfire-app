# `Bonfire.CommunityRules.TemplateChanges`
[🔗](https://github.com/bonfire-networks/bonfire_community_rules/blob/main/lib/template_changes.ex#L1)

What admins changed in the template of rules, kept apart from the template itself so that a rule they deleted stays deleted, and the rules they didn't touch stay up to date and translated.

The changes are `%{section_id => %{rule_id => change}}` with string ids, where a change is `false` for a deleted rule, else the fields that were set (eg. `%{name: "Be kind"}`). A rule the template doesn't have is an added one.

# `apply_to`

Returns the template with the changes made to it. Added rules come after the section's own, in the order of their ids.

    iex> template = [behavior: [sections: [spam: [rules: [no_ads: %{name: "No ads"}, no_bots: %{name: "No bots"}]]]]]
    iex> changes = %{"spam" => %{"no_ads" => false, "no_bots" => %{name: "No robots"}, "a1" => %{name: "Be kind"}}}
    iex> Bonfire.CommunityRules.TemplateChanges.apply_to(template, changes)
    [behavior: [sections: [spam: [rules: [{:no_bots, %{name: "No robots"}}, {"a1", %{name: "Be kind"}}]]]]]

# `get`

The saved changes at the given scope.

# `put`

Adds one change to the others. Fields set earlier on the same rule stay.

    iex> %{}
    ...> |> Bonfire.CommunityRules.TemplateChanges.put("spam", "a1", %{name: "No ads", has_qualifier: true})
    ...> |> Bonfire.CommunityRules.TemplateChanges.put("spam", "a1", %{name: "No adverts"})
    %{"spam" => %{"a1" => %{name: "No adverts", has_qualifier: true}}}

    iex> Bonfire.CommunityRules.TemplateChanges.put(%{"spam" => %{"a1" => %{name: "No ads"}}}, "spam", "a1", false)
    %{"spam" => %{"a1" => false}}

# `save`

Saves changes on top of those already saved. `opts` are those of `Settings.put_raw/3`, which checks that the `current_user` may do this.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
