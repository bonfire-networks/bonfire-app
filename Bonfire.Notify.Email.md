# `Bonfire.Notify.Email`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/email.ex#L1)

Email as a delivery channel, for someone who asked to be emailed as things happen.

`Bonfire.Notify.Preferences` lets this channel through only for a category whose Email setting is Instant, which is not the default. Unset leaves it to the digest (`Bonfire.Notify.Digest`), and Off to nothing.

A target is a person's account address, and only a confirmed one: an address nobody confirmed may not be theirs. Personas sharing an account share its address, and each gets its own email, since each is its own recipient with its own switches.

Sent inline inside the delivery job (`Bonfire.Mailer.send_now/3`), not with `send_async/3`, which starts a task nobody watches: the job is what retries a failed send, so it has to see the failure.

# `configured?`

Whether this instance sends mail: `Swoosh.Adapters.Local` only keeps it in the dev mailbox, which is not sending it to anyone.

# `deliver`

Sends one notification's content to one address, and says what the job should do next.

A mailer that timed out or whose service refused is worth another attempt. A mailer with no configuration is not, since no number of retries configures one.

# `target`

Re-reads the address at delivery time, as this person's, so a changed or unconfirmed one is not written to.

With the person, since the email shows the activity as they would read it.

# `targets`

Each of these people whose account has a confirmed address, in one query.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
