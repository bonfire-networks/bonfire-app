# `Bonfire.Classify.Web.GroupNavigation`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/web/group_navigation.ex#L1)

Preserves the entry page while navigating between a group and its topics.

# `link`

Carries the entry page on a child or parent link.

    iex> Bonfire.Classify.Web.GroupNavigation.link("/+notes", "/groups")
    "/+notes?group_from=%2Fgroups"

# `return_to`

Resolves a local entry page, falling back to the groups directory.

    iex> Bonfire.Classify.Web.GroupNavigation.return_to(%{}, "http://localhost:4000/feed?sort=latest")
    "/feed?sort=latest"
    iex> Bonfire.Classify.Web.GroupNavigation.return_to(%{"group_from" => "/feed?sort=latest"}, "http://localhost:4000/+notes")
    "/feed?sort=latest"
    iex> Bonfire.Classify.Web.GroupNavigation.return_to(%{}, "http://localhost:4000/group/books")
    "/groups"
    iex> Bonfire.Classify.Web.GroupNavigation.return_to(%{"group_from" => "//example.com"})
    "/groups"

# `topic_path`

The URL of a topic inside its group (`/<group>/topic/<topic>`), which `GroupLive` renders within the group frame. One place for it, so every link to a topic agrees.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
