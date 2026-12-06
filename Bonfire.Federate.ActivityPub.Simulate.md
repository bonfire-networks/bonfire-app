# `Bonfire.Federate.ActivityPub.Simulate`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/simulate.ex#L1)

# `actor_json`

# `actor_json`

Build actor JSON for an arbitrary actor id and username, e.g. a numeric-id instance (todon.nl style) whose AP id is `/ap/users/<numeric>` while the web url is `/@username`. Host-scoped fields are derived from the id.

# `break_user_images!`

Corrupts a user's avatar and/or banner media paths to broken URLs,
for testing the image 404 → fallback + actor refetch flow.

Options:
- `avatar: true` — break the avatar (icon) URL
- `banner: true` — break the banner (image) URL

# `fake_remote_user`

# `fake_remote_user_broken_images!`

Fetches a real remote actor then corrupts their avatar/banner media paths to broken URLs,
for manual browser testing of the image 404 → fallback + actor refetch flow.

## Usage in iex (`just iex`):

    Bonfire.Federate.ActivityPub.Simulate.fake_remote_user_broken_images!()

Then visit the returned profile URL and observe:
- Avatar: skeleton shows, then fallback icon appears after ~2s retry
- Banner: CSS bg-image silently fails, refetch enqueued
- Oban queue: a RemoteFetcherWorker job for the actor's AP ID

# `webfingered`

A WebFinger JRD for `username` on the host of `actor_id`, pointing to `actor_id`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
