# `Bonfire.Notify.EmailContent`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/email_content.ex#L1)

A notification's content (`Bonfire.Notify.Content`) as an email: the activity as the feed shows it, through `Bonfire.UI.Social.ActivityLive`'s email template, inside the email layout (`Bonfire.Mailer.Render.templated/4`).

Rendered for the person it is sent to, since what an activity says turns on who reads it (a post is a mention to the person it names), and in the language the notification was assembled in, which the content records as `locale`. Both UI modules are asked rather than named, so this extension does not depend on them; without them the email says what a push says.

# `activity_email`

One activity as `%{mjml:, text:}` for this reader, both from one preparation, through `ActivityLive`'s email templates. Without a layout, and the MJML not yet HTML, so several can go in one email (the digest). The same rendering an instant email uses. `nil` when the UI extension that owns the templates is not there.

# `new`

An email, without a recipient, for this notification content and the person reading it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
