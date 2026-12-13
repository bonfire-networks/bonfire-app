# `Bonfire.Social.Fake`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/testing/fake.ex#L1)

# `create_test_content`

# `fake_remote_user!`

# `feed_preset_test_params`

# `move_to_federated_feed`

# `post_with_media`

# `publish_media`

# `upload_media`

Uploads a fixture file for `user` and returns the Media.

Uploads of the same bytes by one user are deduplicated into one Media row. So for `:images`, successive calls in one process (one test) upload different files in turn, taken from `Bonfire.Files.Simulation.image_files/0`. The first call in a test uploads `Bonfire.Files.Simulation.icon_file/0`.

Limits:
- The list is short (5 files). Past that, files repeat and a user gets the same Media again. To be sure of distinct rows, pass your own file to `Bonfire.Files.upload/4`, or upload the files yourself.
- The count is per process. Calls from `setup_all`, spawned tasks or LiveView processes start again at the first file, so they can duplicate the test's own uploads. Upload your own file in those cases.
- Later calls get files of other sizes and types than the first, so do not rely on a given image's dimensions, type or file name. Upload `Bonfire.Files.Simulation.icon_file/0` yourself for that.
- A test that wants deduplication should upload the same file itself.

Other types (`:videos`, `:audio`) always upload the same file.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
