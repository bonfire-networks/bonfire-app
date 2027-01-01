# Bonfire v1.2.0-community-rc.1 - API Reference

## Modules

- Data schemas
  - [Bonfire.Data.AccessControl.Acl](Bonfire.Data.AccessControl.Acl.md): Conceptually, a complete list of all permissions for everybody.
In practice, it's a partial specification, and anything not
explicitly granted is assumed to be denied.
  - [Bonfire.Data.AccessControl.Circle](Bonfire.Data.AccessControl.Circle.md): 
  - [Bonfire.Data.AccessControl.Controlled](Bonfire.Data.AccessControl.Controlled.md): An object is linked to one or more `Acl`s by the `Controlled` multimixin, which pairs an object ID with an ACL ID. Because it is a multimixin, a given object can have multiple ACLs applied. In the case of overlap, permissions are combined with `false` being prioritised.

  - [Bonfire.Data.AccessControl.Encircle](Bonfire.Data.AccessControl.Encircle.md): 
  - [Bonfire.Data.AccessControl.Grant](Bonfire.Data.AccessControl.Grant.md): 
  - [Bonfire.Data.AccessControl.InstanceAdmin](Bonfire.Data.AccessControl.InstanceAdmin.md): A mixin for superpowers
  - [Bonfire.Data.AccessControl.Stereotyped](Bonfire.Data.AccessControl.Stereotyped.md): A marker that identifies special context-dependent semantics to the system.

  - [Bonfire.Data.AccessControl.Verb](Bonfire.Data.AccessControl.Verb.md): 
  - [Bonfire.Data.ActivityPub.Actor](Bonfire.Data.ActivityPub.Actor.md): 

  - [Bonfire.Data.ActivityPub.Actor.Migration](Bonfire.Data.ActivityPub.Actor.Migration.md)
  - [Bonfire.Data.ActivityPub.Peer](Bonfire.Data.ActivityPub.Peer.md): Federated instances
  - [Bonfire.Data.ActivityPub.Peered](Bonfire.Data.ActivityPub.Peered.md): Federated actors or objects.
  - [Bonfire.Data.Assort.Ranked](Bonfire.Data.Assort.Ranked.md): A reusable table to link child or related items and also rank sibling items.
  - [Bonfire.Data.Assort.Ranked.Migration](Bonfire.Data.Assort.Ranked.Migration.md)
  - [Bonfire.Data.Edges.Edge](Bonfire.Data.Edges.Edge.md)
  - [Bonfire.Data.Edges.EdgeTotal](Bonfire.Data.Edges.EdgeTotal.md)
  - [Bonfire.Data.Identity.Account](Bonfire.Data.Identity.Account.md): An account is an identity for authentication purposes. An account
has one or more credentials with which it may identify.

  - [Bonfire.Data.Identity.Accounted](Bonfire.Data.Identity.Accounted.md): A mixin for an account ID, indicating ownership
  - [Bonfire.Data.Identity.Alias](Bonfire.Data.Identity.Alias.md)
  - [Bonfire.Data.Identity.AuthSecondFactor](Bonfire.Data.Identity.AuthSecondFactor.md): A mixin that stores a second factor secret to authenticate an account.

  - [Bonfire.Data.Identity.CareClosure](Bonfire.Data.Identity.CareClosure.md): A recursive view of all entities taken care of by their root entities.
  - [Bonfire.Data.Identity.Caretaker](Bonfire.Data.Identity.Caretaker.md): The entity responsible for something. In practice, it means that
something is deleted when its caretaker is deleted.
  - [Bonfire.Data.Identity.Character](Bonfire.Data.Identity.Character.md): A username mixin that denies reuse of the same or *visually similar* usernames, even after a username has been deleted.
  - [Bonfire.Data.Identity.Credential](Bonfire.Data.Identity.Credential.md): A Mixin that provides a password for local login.

  - [Bonfire.Data.Identity.Credential.Migration](Bonfire.Data.Identity.Credential.Migration.md)
  - [Bonfire.Data.Identity.Email](Bonfire.Data.Identity.Email.md)
  - [Bonfire.Data.Identity.Email.ConfirmToken](Bonfire.Data.Identity.Email.ConfirmToken.md): Ecto type for the emailed confirm, sign-in and reset token. The value that goes to the database is `"sha256:" <> hash`, so a read of the table (backup, SQL injection, replica) doesn't yield working links. The struct returned by an insert or update still holds the plain token (to put in the email), while a loaded row holds the stored value.
  - [Bonfire.Data.Identity.ExtraInfo](Bonfire.Data.Identity.ExtraInfo.md)
  - [Bonfire.Data.Identity.Language](Bonfire.Data.Identity.Language.md)
  - [Bonfire.Data.Identity.Named](Bonfire.Data.Identity.Named.md)
  - [Bonfire.Data.Identity.Self](Bonfire.Data.Identity.Self.md)
  - [Bonfire.Data.Identity.Settings](Bonfire.Data.Identity.Settings.md): A mixin that stores settings (of the instance, account, user, etc) as an Erlang Term (typically a map or keyword list) encoded to binary.

  - [Bonfire.Data.Identity.SettingsJSONSerdeData](Bonfire.Data.Identity.SettingsJSONSerdeData.md): A custom Ecto type (based on `EctoSparkles.JSONSerdeData`) for handling the serialization of arbitrary data types stored as JSON data in the database. Requires the underlying DB field to be a map / JSONB field.

  - [Bonfire.Data.Identity.User](Bonfire.Data.Identity.User.md): A persona. A person (account) may have more than one user, but this
is not exposed publicly (except to local instance administrators),
so it is as if they are different people.

  - [Bonfire.Data.SharedUser](Bonfire.Data.SharedUser.md): A mixin for shared user personas (which multiple accounts can use)

  - [Bonfire.Data.Social.APActivity](Bonfire.Data.Social.APActivity.md)
  - [Bonfire.Data.Social.Activity](Bonfire.Data.Social.Activity.md)
  - [Bonfire.Data.Social.Bookmark](Bonfire.Data.Social.Bookmark.md)
  - [Bonfire.Data.Social.Boost](Bonfire.Data.Social.Boost.md)
  - [Bonfire.Data.Social.Created](Bonfire.Data.Social.Created.md)
  - [Bonfire.Data.Social.Emoji](Bonfire.Data.Social.Emoji.md)
  - [Bonfire.Data.Social.Feed](Bonfire.Data.Social.Feed.md)
  - [Bonfire.Data.Social.FeedPublish](Bonfire.Data.Social.FeedPublish.md): A multimixin for an activity/object appearing in a feed.
  - [Bonfire.Data.Social.Flag](Bonfire.Data.Social.Flag.md)
  - [Bonfire.Data.Social.Follow](Bonfire.Data.Social.Follow.md)
  - [Bonfire.Data.Social.FollowCount](Bonfire.Data.Social.FollowCount.md): Schema for batch-querying follow counts from the follow_total database view.
Created by `Bonfire.Data.Social.Follow.Migration.migrate_follow_total_view/0`.

  - [Bonfire.Data.Social.Like](Bonfire.Data.Social.Like.md)
  - [Bonfire.Data.Social.Message](Bonfire.Data.Social.Message.md)
  - [Bonfire.Data.Social.Moderation](Bonfire.Data.Social.Moderation.md): A record of one moderation action (a lock, a hide, a ban, …), for the moderation log.
  - [Bonfire.Data.Social.Pin](Bonfire.Data.Social.Pin.md)
  - [Bonfire.Data.Social.Post](Bonfire.Data.Social.Post.md)
  - [Bonfire.Data.Social.PostContent](Bonfire.Data.Social.PostContent.md)
  - [Bonfire.Data.Social.Profile](Bonfire.Data.Social.Profile.md)
  - [Bonfire.Data.Social.Replied](Bonfire.Data.Social.Replied.md)
  - [Bonfire.Data.Social.Request](Bonfire.Data.Social.Request.md)
  - [Bonfire.Data.Social.Seen](Bonfire.Data.Social.Seen.md):   Track seen/unseen (similar to read/unread, but only indicates that it was displayed in a feed or other listing for the user, not that they actually read it) status of things (usually an `Activity`)

  - [Bonfire.Data.Social.Sensitive](Bonfire.Data.Social.Sensitive.md)

- UI extensions
  - [Bonfire.UI.Boundaries](Bonfire.UI.Boundaries.md): 
  - [Bonfire.UI.Boundaries.CircleSettingsModule](Bonfire.UI.Boundaries.CircleSettingsModule.md): Lets an extension add a section to the settings of a circle (the "Manage" view of a circle, `Bonfire.UI.Boundaries.CirclesManagerLive`), such as "Offer paid membership".
  - [Bonfire.UI.Boundaries.Fake](Bonfire.UI.Boundaries.Fake.md)
  - [Bonfire.UI.Boundaries.IfCan](Bonfire.UI.Boundaries.IfCan.md): Shows its content only if the viewer may do `check_object_boundary`'s verbs on `object`, checked in one batch for every `IfCan` on the page (`Bonfire.Boundaries.LiveHandler.maybe_check_boundaries/2`). Otherwise it shows `if_not` or `if_not_say`, or with neither renders an empty `hidden` root.
## Properties
  - [Bonfire.UI.Boundaries.Routes](Bonfire.UI.Boundaries.Routes.md)
  - [Bonfire.UI.Boundaries.YesMaybeFalseLive.Examples](Bonfire.UI.Boundaries.YesMaybeFalseLive.Examples.md): Examples of `Bonfire.UI.Boundaries.YesMaybeFalseLive` with fake data and no database, to show the real component in help pages and in the dev component catalogue (`/storybook`).
  - [Bonfire.UI.Common](Bonfire.UI.Common.md): 
A library of common utils and helpers used across Bonfire extensions
  - [Bonfire.UI.Common.Cache.HTTPPurge.Cloudflare](Bonfire.UI.Common.Cache.HTTPPurge.Cloudflare.md): HTTP cache purge adapter for Cloudflare.
  - [Bonfire.UI.Common.Cache.HTTPPurge.Nginx](Bonfire.UI.Common.Cache.HTTPPurge.Nginx.md): HTTP cache purge adapter for Nginx.
  - [Bonfire.UI.Common.Cache.HTTPPurge.StaticGenerator](Bonfire.UI.Common.Cache.HTTPPurge.StaticGenerator.md): HTTP cache purge adapter for `Bonfire.UI.Common.StaticGenerator`.
  - [Bonfire.UI.Common.Cache.HTTPPurge.Varnish](Bonfire.UI.Common.Cache.HTTPPurge.Varnish.md): HTTP cache purge adapter for Varnish.
  - [Bonfire.UI.Common.CacheControlPlug](Bonfire.UI.Common.CacheControlPlug.md): Plug for setting HTTP cache-control headers on public (unauthenticated) responses, and for tagging responses with surrogate keys for targeted CDN purging. 
  - [Bonfire.UI.Common.CodeTheme](Bonfire.UI.Common.CodeTheme.md): Generates `assets/css/current_code_theme.css`, the syntax highlighting colours for code blocks that `Bonfire.Common.Text` renders with the Lumis `:html_linked` formatter.
  - [Bonfire.UI.Common.ComponentID](Bonfire.UI.Common.ComponentID.md)
  - [Bonfire.UI.Common.ComponentRenderHandler](Bonfire.UI.Common.ComponentRenderHandler.md): WIP: A module for handling component rendering with enhanced error reporting.
  - [Bonfire.UI.Common.CoreComponents](Bonfire.UI.Common.CoreComponents.md): Provides core UI components.
  - [Bonfire.UI.Common.DesignSystem](Bonfire.UI.Common.DesignSystem.md): Bonfire Design System
  - [Bonfire.UI.Common.DesignSystem.ButtonLive](Bonfire.UI.Common.DesignSystem.ButtonLive.md): A design system Button component for actions (not navigation).
  - [Bonfire.UI.Common.DesignSystem.ElementsLive](Bonfire.UI.Common.DesignSystem.ElementsLive.md): Small presentational design-system primitives (HEEx function components),
bound to the theme tokens so they re-skin per `data-theme`.
  - [Bonfire.UI.Common.DesignSystem.Helpers](Bonfire.UI.Common.DesignSystem.Helpers.md): Shared helper functions for design system components.
These handle common patterns like Phoenix LiveView attribute conversion.

  - [Bonfire.UI.Common.DesignSystem.IconButtonLive](Bonfire.UI.Common.DesignSystem.IconButtonLive.md): An icon-only button component with expanded touch targets.
  - [Bonfire.UI.Common.EmbedOrigins](Bonfire.UI.Common.EmbedOrigins.md): The `IFRAME_ALLOWED_ORIGINS` allowlist, parsed the same way for both of its consumers — which need deliberately different strictness
  - [Bonfire.UI.Common.Endpoint.LiveReload](Bonfire.UI.Common.Endpoint.LiveReload.md)
  - [Bonfire.UI.Common.EndpointTemplate](Bonfire.UI.Common.EndpointTemplate.md)
  - [Bonfire.UI.Common.ErrorHandling](Bonfire.UI.Common.ErrorHandling.md)
  - [Bonfire.UI.Common.ErrorHelpers](Bonfire.UI.Common.ErrorHelpers.md): Conveniences for translating and building error messages.

  - [Bonfire.UI.Common.ErrorReportingPlug](Bonfire.UI.Common.ErrorReportingPlug.md)
  - [Bonfire.UI.Common.ExternalForward](Bonfire.UI.Common.ExternalForward.md): Lets a form post end at another site or app under `form-action 'self'`.
  - [Bonfire.UI.Common.FeedFilterControlModule](Bonfire.UI.Common.FeedFilterControlModule.md): Controls that extensions add to the feed filters editor, one row each, for a filter they own (the query half of that filter is a `Bonfire.Common.FeedFilterModule`, and the field is declared in the extension's config).
  - [Bonfire.UI.Common.FontHelper](Bonfire.UI.Common.FontHelper.md)
  - [Bonfire.UI.Common.InstanceFaviconPlug](Bonfire.UI.Common.InstanceFaviconPlug.md)
  - [Bonfire.UI.Common.LiveExampleLive](Bonfire.UI.Common.LiveExampleLive.md): Shows the real component of an examples module, with the fake data of one of its examples, in a page such as a guide (see `Bonfire.Common.Docs.example_parts/1`). The same examples module feeds the dev component catalogue at `/storybook`.
  - [Bonfire.UI.Common.LiveHandlers](Bonfire.UI.Common.LiveHandlers.md): LiveHandlers provides a standardized way to handle various LiveView events (params, events, info) and route them to appropriate handler modules, enabling you to easily handle the same event in multiple live views or components using the same code.
  - [Bonfire.UI.Common.LivePlugModule](Bonfire.UI.Common.LivePlugModule.md): Add modules to the app's web routes.
  - [Bonfire.UI.Common.LivePlugs](Bonfire.UI.Common.LivePlugs.md): Like a plug, but for a liveview
  - [Bonfire.UI.Common.LivePlugs.AllowTestSandbox](Bonfire.UI.Common.LivePlugs.AllowTestSandbox.md)
  - [Bonfire.UI.Common.LivePlugs.Csrf](Bonfire.UI.Common.LivePlugs.Csrf.md)
  - [Bonfire.UI.Common.LivePlugs.Helpers](Bonfire.UI.Common.LivePlugs.Helpers.md): Like a plug, but for a liveview
  - [Bonfire.UI.Common.LivePlugs.LayoutWidgets](Bonfire.UI.Common.LivePlugs.LayoutWidgets.md): Assigns `layout_widgets`: the widgets a flavour shows on every page, in the right sidebar, by listing them with `config :bonfire_ui_common, Bonfire.UI.Common.LayoutLive, widgets: [sidebar: [id]]`. An admin can turn one off with `[Bonfire.UI.Common.LayoutLive, :include, id]`.
  - [Bonfire.UI.Common.LivePlugs.Locale](Bonfire.UI.Common.LivePlugs.Locale.md)
  - [Bonfire.UI.Common.LivePlugs.RequireUidParams](Bonfire.UI.Common.LivePlugs.RequireUidParams.md): Answers 404 for a request whose path params are not IDs, before the view loads anything: no query, boundary check or render.
  - [Bonfire.UI.Common.LivePlugs.StaticChanged](Bonfire.UI.Common.LivePlugs.StaticChanged.md)
  - [Bonfire.UI.Common.LogStreamHandler](Bonfire.UI.Common.LogStreamHandler.md): An Erlang `:logger` handler that fans every (matching) log event out over `Bonfire.Common.PubSub` so the admin LiveDashboard logs page can stream logs in real time.
  - [Bonfire.UI.Common.LogStreamManager](Bonfire.UI.Common.LogStreamManager.md): Owns the lifecycle of `Bonfire.UI.Common.LogStreamHandler` and the live (shared) filter for
the admin log-streaming LiveDashboard page.
  - [Bonfire.UI.Common.LogStreamPage](Bonfire.UI.Common.LogStreamPage.md): LiveDashboard page that streams `Logger` output in real time.
  - [Bonfire.UI.Common.MaybePlausibleProxyPlug](Bonfire.UI.Common.MaybePlausibleProxyPlug.md): Proxies the Plausible analytics script and `/api/event` endpoint when enabled via the `:bonfire_ui_common, :plausible_proxy` config (see `Bonfire.UI.Common.RuntimeConfig`). The script is cached for an hour.
  - [Bonfire.UI.Common.MaybeStaticGeneratorPlug](Bonfire.UI.Common.MaybeStaticGeneratorPlug.md): Plug that serves cacheable public pages from a oneor two tier cache for unauthenticated guests, before the request reaches Phoenix routing
  - [Bonfire.UI.Common.Modularity.DeclareHelpers](Bonfire.UI.Common.Modularity.DeclareHelpers.md)
  - [Bonfire.UI.Common.MultiTenancyPlug](Bonfire.UI.Common.MultiTenancyPlug.md)
  - [Bonfire.UI.Common.MultiselectLive.LiveHandler](Bonfire.UI.Common.MultiselectLive.LiveHandler.md)
  - [Bonfire.UI.Common.NavModule](Bonfire.UI.Common.NavModule.md): Add items to extensions' navigation sidebar.

  - [Bonfire.UI.Common.Notifications](Bonfire.UI.Common.Notifications.md)
  - [Bonfire.UI.Common.ObjectIcon](Bonfire.UI.Common.ObjectIcon.md): The icon that stands for an object (`name/2`), and the shape of an icon as an SVG (`svg/1`) for where the stylesheet doesn't reach, such as inside an image.

  - [Bonfire.UI.Common.OverloadShedPlug](Bonfire.UI.Common.OverloadShedPlug.md): Sheds traffic when `Bonfire.Common.Overload` reports overload, the class×level shed matrix in one plug.
  - [Bonfire.UI.Common.PageTimingStorage](Bonfire.UI.Common.PageTimingStorage.md): ETS-backed circular buffer for page timing data, displayed in the profiler dashboard.
Configure via `PAGE_PROFILER_ENABLED=true` and `PAGE_PROFILER_MAX_ENTRIES=500` in `.env`.

  - [Bonfire.UI.Common.PageTimingTelemetry](Bonfire.UI.Common.PageTimingTelemetry.md): Telemetry handler for LiveView and router events. Records timing to the
process dictionary for correlation with the HTTP request in `ServerTimingPlug`.
  - [Bonfire.UI.Common.Plugs.AllowTestSandbox](Bonfire.UI.Common.Plugs.AllowTestSandbox.md): Plug that allows Ecto sandbox access for controller processes during tests.
Similar to LivePlugs.AllowTestSandbox but for regular HTTP requests.

  - [Bonfire.UI.Common.Plugs.CSPReport](Bonfire.UI.Common.Plugs.CSPReport.md): Receives the Content-Security-Policy violation reports that browsers POST to `path/0`, so the report-only script policy shows what enforcing it would break.
  - [Bonfire.UI.Common.Plugs.ClientTimezonePlug](Bonfire.UI.Common.Plugs.ClientTimezonePlug.md): Sets `client_timezone` in the conn's assigns from the `timezone` cookie that the browser keeps up to date (`bonfire_basic.js`), when it names a real zone (`Bonfire.UI.Common.LivePlugs.Helpers.known_timezone/1`, which also reads the zone a connected LiveView sends), and when no zone is set already. It is how a controller, and the first (not connected) render of a LiveView page, know the zone of a guest, who has no LiveView socket (`Bonfire.UI.Common.LivePlugs.Helpers` puts it in the context).
  - [Bonfire.UI.Common.Plugs.ContentSecurityPolicy](Bonfire.UI.Common.Plugs.ContentSecurityPolicy.md): Adds to the response's `content-security-policy` header the directives that cannot break a page, and sends the script policy as `content-security-policy-report-only`, so a browser logs what an enforced policy would block without blocking it.
  - [Bonfire.UI.Common.Plugs.IframeEmbeddablePlug](Bonfire.UI.Common.Plugs.IframeEmbeddablePlug.md): Removes the default `x-frame-options: SAMEORIGIN` header set by
`put_secure_browser_headers` and replaces it with a CSP `frame-ancestors`
directive, allowing this page to be embedded in iframes from external origins.
  - [Bonfire.UI.Common.Plugs.LiveViewFormat](Bonfire.UI.Common.Plugs.LiveViewFormat.md): A LiveView page renders only as HTML, whatever format the `Accept` header negotiated (`:browser_accepts` lists formats such as `text` and `xml` for the controllers that serve them). Any other format would reach `Plug.Conn.send_resp/3` as an unencoded `{:safe, iodata}` and crash.
  - [Bonfire.UI.Common.Plugs.MaybeActivityRedirectPlug](Bonfire.UI.Common.Plugs.MaybeActivityRedirectPlug.md)
  - [Bonfire.UI.Common.Plugs.MaybeCSRFPlug](Bonfire.UI.Common.Plugs.MaybeCSRFPlug.md): Applies CSRF protection only for authenticated requests.
  - [Bonfire.UI.Common.Plugs.TrustedRemoteIp](Bonfire.UI.Common.Plugs.TrustedRemoteIp.md): Sets the request's `remote_ip` to the client's address from the forwarding headers (`x-forwarded-for` and the like), but only when the request comes from a trusted proxy: a peer on loopback or a private network (a reverse proxy on the same host or network), or in the CIDR blocks of `config :bonfire_ui_common, :trusted_proxies` (env `TRUSTED_PROXIES`). A client connecting directly from anywhere else keeps its own address, so it cannot pick the address that rate limits and logs see by sending a header.

  - [Bonfire.UI.Common.Presence](Bonfire.UI.Common.Presence.md): WIP for tracking online users. Used by `PersistentLive`
  - [Bonfire.UI.Common.PreviewContentLive](Bonfire.UI.Common.PreviewContentLive.md): A special 'modal' for previewing objects from a feed without redirecting to a new view (so we can go back to where we were in the feed)
  - [Bonfire.UI.Common.ProcessCpuDashboardPage](Bonfire.UI.Common.ProcessCpuDashboardPage.md): LiveDashboard page ranking processes by CPU work done in a window, at `/admin/system/process_cpu`.
  - [Bonfire.UI.Common.ProfilerDashboardPage](Bonfire.UI.Common.ProfilerDashboardPage.md): LiveDashboard page showing timing breakdowns for HTTP requests.
Enable via `PAGE_PROFILER_ENABLED=true`, then visit `/admin/system/page_profiler`.

  - [Bonfire.UI.Common.QRCodeLive.LiveHandler](Bonfire.UI.Common.QRCodeLive.LiveHandler.md)
  - [Bonfire.UI.Common.RateLimit](Bonfire.UI.Common.RateLimit.md): Rate limiter for Bonfire using Hammer 7.x with ETS backend.
  - [Bonfire.UI.Common.RawBodyReader](Bonfire.UI.Common.RawBodyReader.md): Default `Plug.Parsers` body reader for every flavour. 
  - [Bonfire.UI.Common.ReusableModalLive](Bonfire.UI.Common.ReusableModalLive.md): The classic **modal**
  - [Bonfire.UI.Common.Routes](Bonfire.UI.Common.Routes.md)
  - [Bonfire.UI.Common.RoutesModule](Bonfire.UI.Common.RoutesModule.md): Add modules to the app's web routes.
  - [Bonfire.UI.Common.RuntimeConfig](Bonfire.UI.Common.RuntimeConfig.md)
  - [Bonfire.UI.Common.SEO](Bonfire.UI.Common.SEO.md)
  - [Bonfire.UI.Common.SEOImage](Bonfire.UI.Common.SEOImage.md)
  - [Bonfire.UI.Common.ServerTimingPlug](Bonfire.UI.Common.ServerTimingPlug.md): Plug that adds Server-Timing headers to HTTP responses and records to the profiler dashboard.
  - [Bonfire.UI.Common.ServerTimingTelemetry](Bonfire.UI.Common.ServerTimingTelemetry.md): Telemetry handlers for Server-Timing metrics collection.
  - [Bonfire.UI.Common.SettingsModule](Bonfire.UI.Common.SettingsModule.md): Settings nav & components

  - [Bonfire.UI.Common.SidebarChildLinks](Bonfire.UI.Common.SidebarChildLinks.md): A sidebar row's link with the links under it, folded away in a `<details>`: the groups sidebar shows a group's topics so, the settings sidebar a page's sub-pages.
  - [Bonfire.UI.Common.SmartInput.LiveHandler](Bonfire.UI.Common.SmartInput.LiveHandler.md)
  - [Bonfire.UI.Common.SmartInputModule](Bonfire.UI.Common.SmartInputModule.md): Find a smart input module via the object type(s) it can create, or vice versa. Backed by a global cache of known smart input modules.
  - [Bonfire.UI.Common.StaticGeneratedPlug](Bonfire.UI.Common.StaticGeneratedPlug.md)
  - [Bonfire.UI.Common.StaticGenerator](Bonfire.UI.Common.StaticGenerator.md): Static-site generator which can take a list of URLs served by the current Phoenix server and output static HTML for them

  - [Bonfire.UI.Common.TailwindSources](Bonfire.UI.Common.TailwindSources.md): Generates `assets/css/_tailwind_sources.css` so Tailwind v4 sees all bonfire extensions.
  - [Bonfire.UI.Common.Testing.Helpers](Bonfire.UI.Common.Testing.Helpers.md)
  - [Bonfire.UI.Common.ThemeHelper](Bonfire.UI.Common.ThemeHelper.md): Helper functions to handle theme selection and application.
Uses the new OKLCH color format and updated CSS variable naming scheme.

  - [Bonfire.UI.Common.Timing](Bonfire.UI.Common.Timing.md): Macros for instrumenting code blocks with Server-Timing metrics.
  - [Bonfire.UI.Common.WidgetModule](Bonfire.UI.Common.WidgetModule.md): Widgets: components that can be added to the dashboard or sidebards

  - [Bonfire.UI.Common.Widgets](Bonfire.UI.Common.Widgets.md): Every widget places can offer: the ones extensions declare (`declare_widget`, see `Bonfire.UI.Common.WidgetModule`), and the custom ones admins write in instance settings.
  - [Bonfire.UI.Common.Widgets.LiveHandler](Bonfire.UI.Common.Widgets.LiveHandler.md): Edit mode's events: a signed-in person changes a page's widgets on the page itself, for themselves only, or on a settings page (`assign_settings_page/4`), where an admin can set the instance's defaults.
  - [Bonfire.UI.Console](Bonfire.UI.Console.md): 
Gives an admin a live Elixir (IEx) shell inside the running instance, from a page in the browser, for a window that closes by itself. It exists so an operator can hand someone debugging access for a day without giving them SSH keys or a deploy account.
  - [Bonfire.UI.Console.Gate](Bonfire.UI.Console.Gate.md): Decides whether this instance is armed for console access, and until when.
  - [Bonfire.UI.Console.PurgeWorker](Bonfire.UI.Console.PurgeWorker.md): Everything about *when* the console gets disarmed.
  - [Bonfire.UI.Console.RuntimeConfig](Bonfire.UI.Console.RuntimeConfig.md)
  - [Bonfire.UI.Console.Web.Routes](Bonfire.UI.Console.Web.Routes.md): Self-registering routes, picked up by `Bonfire.UI.Common.RoutesModule.use_modules/0` in the app's
router — so including or excluding this extension needs no edit to the app repo.

  - [Bonfire.UI.Groups](Bonfire.UI.Groups.md): 
Pages and UI components for groups in Bonfire.
  - [Bonfire.UI.Groups.GroupUpdates](Bonfire.UI.Groups.GroupUpdates.md): The group tiles and feed filters shared by the /groups page and its dashboard widget, so both show the same groups and posts.
  - [Bonfire.UI.Groups.LiveHandler](Bonfire.UI.Groups.LiveHandler.md)
  - [Bonfire.UI.Groups.Routes](Bonfire.UI.Groups.Routes.md)
  - [Bonfire.UI.Groups.RuntimeConfig](Bonfire.UI.Groups.RuntimeConfig.md)
  - [Bonfire.UI.Me](Bonfire.UI.Me.md): ![](https://i.imgur.com/XoQvDCW.png)
  - [Bonfire.UI.Me.AuthBackgroundUploader](Bonfire.UI.Me.AuthBackgroundUploader.md): Uploader for auth page background images. Stores without resizing to preserve full resolution.
  - [Bonfire.UI.Me.EmailLink](Bonfire.UI.Me.EmailLink.md): What the views behind an emailed link (signup confirmation, magic-link sign-in, password reset) have in common.
  - [Bonfire.UI.Me.InstanceSettings](Bonfire.UI.Me.InstanceSettings.md): Who may open each tab of the instance settings (`/settings/instance/<tab>`), and whether they may change it or only look.
  - [Bonfire.UI.Me.InstanceSetup.LiveHandler](Bonfire.UI.Me.InstanceSetup.LiveHandler.md): The events of the three pages that set up a new instance: saves the first (`Bonfire.UI.Me.InstanceSetupLive`), switches what the second shows (`Bonfire.UI.Me.InstanceSetupPagesLive`), and sends the test email and makes the invite link of the last (`Bonfire.UI.Me.InstanceSetupInviteLive`).
  - [Bonfire.UI.Me.InviteRequestLive](Bonfire.UI.Me.InviteRequestLive.md): How a guest gets an account on an instance that has closed open sign-ups: its external sign-up page if there is one (such as a Ghost site), else its contact address for invite requests. The guest Sign up action reads it (`Bonfire.UI.Common.GuestAuthActionsLive`).
  - [Bonfire.UI.Me.LivePlugs.AccountRequired](Bonfire.UI.Me.LivePlugs.AccountRequired.md)
  - [Bonfire.UI.Me.LivePlugs.AdminRequired](Bonfire.UI.Me.LivePlugs.AdminRequired.md): Halts unless the current account is an instance admin.
  - [Bonfire.UI.Me.LivePlugs.InstanceConfigureRequired](Bonfire.UI.Me.LivePlugs.InstanceConfigureRequired.md): Halts unless the current account may configure the instance (`Bonfire.Common.Settings.can_configure_instance?/1`), for the live connection, which doesn't re-run plugs. Route it behind the plug of the same name as well, which guards the first page load.
  - [Bonfire.UI.Me.LivePlugs.LoadCurrentAccount](Bonfire.UI.Me.LivePlugs.LoadCurrentAccount.md)
  - [Bonfire.UI.Me.LivePlugs.LoadCurrentAccountUsers](Bonfire.UI.Me.LivePlugs.LoadCurrentAccountUsers.md)
  - [Bonfire.UI.Me.LivePlugs.LoadCurrentUser](Bonfire.UI.Me.LivePlugs.LoadCurrentUser.md)
  - [Bonfire.UI.Me.LivePlugs.LoadCurrentUserCircles](Bonfire.UI.Me.LivePlugs.LoadCurrentUserCircles.md)
  - [Bonfire.UI.Me.LivePlugs.LoadCurrentUserFromEmbedToken](Bonfire.UI.Me.LivePlugs.LoadCurrentUserFromEmbedToken.md): LivePlug that authenticates a LiveView from a signed embed token passed as a
URL param (`?token=...`).
  - [Bonfire.UI.Me.LivePlugs.OfferInstanceSetup](Bonfire.UI.Me.LivePlugs.OfferInstanceSetup.md): Takes the founder of a new instance to its setup page (`Bonfire.UI.Me.InstanceSetupLive`), until it is saved or skipped.
  - [Bonfire.UI.Me.LivePlugs.UserRequired](Bonfire.UI.Me.LivePlugs.UserRequired.md)
  - [Bonfire.UI.Me.Plugs.AccountRequired](Bonfire.UI.Me.Plugs.AccountRequired.md)
  - [Bonfire.UI.Me.Plugs.AdminRequired](Bonfire.UI.Me.Plugs.AdminRequired.md): Halts unless the current account is an instance admin.
  - [Bonfire.UI.Me.Plugs.GuestOnly](Bonfire.UI.Me.Plugs.GuestOnly.md)
  - [Bonfire.UI.Me.Plugs.InstanceConfigureRequired](Bonfire.UI.Me.Plugs.InstanceConfigureRequired.md): Halts unless the current account may configure the instance (`Bonfire.Common.Settings.can_configure_instance?/1`, the check for instance settings pages and actions; a save checks each key's own verb instead).
  - [Bonfire.UI.Me.Plugs.LoadCurrentAccount](Bonfire.UI.Me.Plugs.LoadCurrentAccount.md)
  - [Bonfire.UI.Me.Plugs.LoadCurrentAccountUsers](Bonfire.UI.Me.Plugs.LoadCurrentAccountUsers.md)
  - [Bonfire.UI.Me.Plugs.LoadCurrentUser](Bonfire.UI.Me.Plugs.LoadCurrentUser.md)
  - [Bonfire.UI.Me.Plugs.LoadCurrentUserFromURIAuthToken](Bonfire.UI.Me.Plugs.LoadCurrentUserFromURIAuthToken.md): Sets `current_user` for routes that feed readers and downloads fetch, from whichever of these comes first, and skips the other: a valid `?token=` (`Bonfire.Me.Auth.URIAuthToken`, which needs no session, so none is read), else the session as `Bonfire.UI.Me.Plugs.LoadCurrentUser` does (which does not look at the token). A token that is not valid for the route, or was rotated, is ignored, so the request gets the session's answer, or a guest's.
  - [Bonfire.UI.Me.Plugs.UserRequired](Bonfire.UI.Me.Plugs.UserRequired.md)
  - [Bonfire.UI.Me.Plugs.UserSessionRequired](Bonfire.UI.Me.Plugs.UserSessionRequired.md): Lightweight auth gate for hot endpoints (e.g. tag/@mention autocomplete on every keystroke):
requires an authenticated user SESSION but does NOT load the full user struct from the DB
(unlike `LoadCurrentUser` + `UserRequired`, which query the user and preload associations).
  - [Bonfire.UI.Me.ProfileHoverCardLive.LiveHandler](Bonfire.UI.Me.ProfileHoverCardLive.LiveHandler.md): Routes the card's `load`. It arrives through the component the hovered link sits in, so from a post's `ActivityLive` the card reuses the user that post loaded; anywhere else it loads by id.

  - [Bonfire.UI.Me.ProfileSEO](Bonfire.UI.Me.ProfileSEO.md): Builds meaningful page metadata (title, description, image) for user/character
profile pages, so that sharing a profile to X, Mastodon, Slack, etc. shows the
person's name, bio and picture instead of the generic instance defaults.
  - [Bonfire.UI.Me.Routes](Bonfire.UI.Me.Routes.md)
  - [Bonfire.UI.Me.RuntimeConfig](Bonfire.UI.Me.RuntimeConfig.md)
  - [Bonfire.UI.Me.SettingsNavConditions](Bonfire.UI.Me.SettingsNavConditions.md): The viewer checks that link pages name with `if:` (see `Bonfire.Common.Settings.declare_settings_category/2`), the ones the hand-written settings sidebars put in each link's `:if`. The registry holds data only, so a declaration names one of these and `Bonfire.UI.Me.SettingsViewLive.nav_items/3` calls it with the viewer's context. Each returns a boolean: anything else hides the link.
  - [Bonfire.UI.Me.SettingsSearch.LiveHandler](Bonfire.UI.Me.SettingsSearch.LiveHandler.md): Searching settings as you type: the sidebar's search form sends `Bonfire.UI.Me.SettingsSearch:search` on change, and the settings page it is on patches to the results for the term.
  - [Bonfire.UI.Me.Sudo](Bonfire.UI.Me.Sudo.md): Conn-side sudo proof: read and stamp the session's factors map, and check an action's requirement against it. The domain logic lives in `Bonfire.Me.SensitiveActions`.
  - [Bonfire.UI.Messages.Routes](Bonfire.UI.Messages.Routes.md)
  - [Bonfire.UI.Messages.RuntimeConfig](Bonfire.UI.Messages.RuntimeConfig.md)
  - [Bonfire.UI.Posts.Benchmark](Bonfire.UI.Posts.Benchmark.md): Benchmarks for the different ways a post page and its comments can be served.
  - [Bonfire.UI.Posts.Routes](Bonfire.UI.Posts.Routes.md)
  - [Bonfire.UI.Posts.RuntimeConfig](Bonfire.UI.Posts.RuntimeConfig.md)
  - [Bonfire.UI.Reactions.ReactionLists.LiveHandler](Bonfire.UI.Reactions.ReactionLists.LiveHandler.md): Shares pagination and profile preloading between the discussion's reaction modals.

  - [Bonfire.UI.Reactions.Routes](Bonfire.UI.Reactions.Routes.md)
  - [Bonfire.UI.Reactions.RuntimeConfig](Bonfire.UI.Reactions.RuntimeConfig.md)
  - [Bonfire.UI.Social.Benchmark](Bonfire.UI.Social.Benchmark.md)
  - [Bonfire.UI.Social.EmbedThreads](Bonfire.UI.Social.EmbedThreads.md): Finds, or creates, the Media post that a page embedding the comments widget is discussed under.
  - [Bonfire.UI.Social.FeedNavigation](Bonfire.UI.Social.FeedNavigation.md): Feed choices, labels, and paths shared by feed navigation and settings.
  - [Bonfire.UI.Social.Graph.Routes](Bonfire.UI.Social.Graph.Routes.md)
  - [Bonfire.UI.Social.Graph.RuntimeConfig](Bonfire.UI.Social.Graph.RuntimeConfig.md)
  - [Bonfire.UI.Social.Integration](Bonfire.UI.Social.Integration.md)
  - [Bonfire.UI.Social.PostContentSEO](Bonfire.UI.Social.PostContentSEO.md): Builds meaningful page metadata (title, description, image) for post/discussion
pages, so sharing a post to X, Mastodon, Slack, etc. shows the actual content
rather than the generic instance defaults.
  - [Bonfire.UI.Social.Routes](Bonfire.UI.Social.Routes.md)
  - [Bonfire.UI.Social.RuntimeConfig](Bonfire.UI.Social.RuntimeConfig.md)
  - [Bonfire.UI.Topics](Bonfire.UI.Topics.md)
  - [Bonfire.UI.Topics.LiveHandler](Bonfire.UI.Topics.LiveHandler.md)
  - [Bonfire.UI.Topics.Routes](Bonfire.UI.Topics.Routes.md)
  - [Bonfire.UI.Topics.RuntimeConfig](Bonfire.UI.Topics.RuntimeConfig.md)

- Bonfire utilities
  - [AnimalAvatarGenerator](AnimalAvatarGenerator.md): Generates avatars that look like cute animal faces. 
  - [Arrows](Arrows.md): 
A handful of (mostly) arrow macros with superpowers.
  - [EctoSparkles](EctoSparkles.md): 
Some helpers to sparkle on top of [Ecto](https://hexdocs.pm/ecto/Ecto.html) 
  - [EctoSparkles.AutoMigrator](EctoSparkles.AutoMigrator.md): Runs ecto migrations automatically on startup (add this to your app's supervision tree)

  - [EctoSparkles.Changesets.Errors](EctoSparkles.Changesets.Errors.md)
  - [EctoSparkles.DataMigration](EctoSparkles.DataMigration.md): A behaviour implemented by our data migrations (generally backfills).
  - [EctoSparkles.DataMigration.Config](EctoSparkles.DataMigration.Config.md): Configuration for a `DataMigration` behaviour module, used by the `DataMigration.Runner`.
  - [EctoSparkles.DataMigration.Runner](EctoSparkles.DataMigration.Runner.md): Runs a `DataMigration`

  - [EctoSparkles.ErlangTermBinary](EctoSparkles.ErlangTermBinary.md): A custom Ecto type for handling the serialization of arbitrary
data types stored as binary data in the database. Requires the
underlying DB field to be a binary.

  - [EctoSparkles.JSONSerdeData](EctoSparkles.JSONSerdeData.md): A custom Ecto type for handling the serialization of arbitrary data types stored as JSON data in the database. Requires the underlying DB field to be a map / JSONB field.
  - [EctoSparkles.Log](EctoSparkles.Log.md): Log Ecto queries, and output warnings for slow or possible n+1 queries
  - [EctoSparkles.Migrator](EctoSparkles.Migrator.md)
  - [EctoSparkles.NPlus1Detector](EctoSparkles.NPlus1Detector.md): Counts repeated queries within one unit of work (LiveView callback or render, HTTP request, Oban job) for N+1 detection.
  - [EctoSparkles.NPlus1Reporter](EctoSparkles.NPlus1Reporter.md): Reports what `EctoSparkles.NPlus1Detector` counted: attaches telemetry handlers to the spans of Phoenix LiveView, LiveComponents, the Phoenix router and Oban, which open a scope when the span starts and log ONE consolidated warning when it ends, for queries repeated ≥ the threshold (`config :ecto_sparkles, :n_plus_1_threshold`, default 3).
  - [EctoSparkles.SanitiseStrings](EctoSparkles.SanitiseStrings.md): Provides functions for sanitising input on `Ecto.Changeset` string fields.

  - [Needle](Needle.md): 
> One foreign key to rule them all and in the darkness, bind them. - Gandalf, paraphrased.
  - [Needle.Changesets](Needle.Changesets.md)
  - [Needle.Form](Needle.Form.md): 

  - [Needle.Migration](Needle.Migration.md): Helpers for writing Pointer-aware migrations.
  - [Needle.Migration.Indexable](Needle.Migration.Indexable.md): Helpers for creating indexes on pointer fields in migrations.
  - [Needle.Mixin](Needle.Mixin.md): If a Pointer represents an object, mixins represent data about the object. Mixins collate optional
additional information about an object. Different types of object will typically make use of
different mixins. You can see these as aspects of the data if you like.
  - [Needle.NotFound](Needle.NotFound.md): We could not find the requested object
  - [Needle.Pointable](Needle.Pointable.md): Sets up an Ecto Schema for a Pointable table.
  - [Needle.Pointer](Needle.Pointer.md): A Pointer is any object that can be referenced by its id.
  - [Needle.Pointers](Needle.Pointers.md): A context for working with Needle, a sort of global foreign key scheme.

  - [Needle.Random](Needle.Random.md): A securely randomly generated UUID keyed table. Not pointable.

  - [Needle.Table](Needle.Table.md): One Table to rule them all. A record of a table participating in the
pointers abstraction - mandatory if participating.

  - [Needle.Tables](Needle.Tables.md): A Global cache of Tables to be queried by their (Pointer) IDs, table
names or Ecto Schema module names.
  - [Needle.UID](Needle.UID.md): 
[![hex.pm](https://img.shields.io/hexpm/v/needle_uid)](https://hex.pm/packages/needle_uid)
[hexdocs](https://hexdocs.pm/needle_uid)
  - [Needle.ULID](Needle.ULID.md): 
[![hex.pm](https://img.shields.io/hexpm/v/needle_ulid)](https://hex.pm/packages/needle_ulid)
[hexdocs](https://hexdocs.pm/needle_ulid)
  - [Needle.ULID.Migration](Needle.ULID.Migration.md)
  - [Needle.Unpointable](Needle.Unpointable.md): Has a UID primary key but is not pointable.

  - [Needle.Virtual](Needle.Virtual.md): Sets up an Ecto Schema for a Virtual Pointable
  - [Releaser.Git](Releaser.Git.md)
  - [Releaser.Publish](Releaser.Publish.md)
  - [Releaser.Tests](Releaser.Tests.md)
  - [Releaser.VersionUtils](Releaser.VersionUtils.md)
  - [Untangle](Untangle.md): 
Logging/inspecting data, and timing functions, with code location information.
  - [Untangle.Time](Untangle.Time.md): Provides timing utilities for measuring function execution time.
  - [Voodoo](Voodoo.md): 
`Voodoo` is a drop-in replacement for the old-style Phoenix path helpers (before `Phoenix.VerifiedRoutes` was introduced) which is more convenient to use.

  - [Voodoo.PathBuilder](Voodoo.PathBuilder.md): Builds URL paths from route patterns without depending on deprecated `Phoenix.Router.Helpers`.
  - [Voodoo.Reverse](Voodoo.Reverse.md): Generates reverse router functions.
  - [Voodoo.RouteHelpers](Voodoo.RouteHelpers.md): Legacy route generation using deprecated `Phoenix.Router.Helpers`.
  - [Bonfire.API.GraphQL](Bonfire.API.GraphQL.md): 
## GraphQL Introduction
  - [Bonfire.API.GraphQL.AltairHelpers](Bonfire.API.GraphQL.AltairHelpers.md): Runtime helpers for AbsintheAltair configuration resolved per-request.

  - [Bonfire.API.GraphQL.Auth](Bonfire.API.GraphQL.Auth.md)
  - [Bonfire.API.GraphQL.CommonResolver](Bonfire.API.GraphQL.CommonResolver.md)
  - [Bonfire.API.GraphQL.CommonSchema](Bonfire.API.GraphQL.CommonSchema.md)
  - [Bonfire.API.GraphQL.Cursor](Bonfire.API.GraphQL.Cursor.md)
  - [Bonfire.API.GraphQL.FetchFields](Bonfire.API.GraphQL.FetchFields.md)
  - [Bonfire.API.GraphQL.FetchPage](Bonfire.API.GraphQL.FetchPage.md)
  - [Bonfire.API.GraphQL.FetchPages](Bonfire.API.GraphQL.FetchPages.md)
  - [Bonfire.API.GraphQL.Fields](Bonfire.API.GraphQL.Fields.md)
  - [Bonfire.API.GraphQL.JSON](Bonfire.API.GraphQL.JSON.md): The Json scalar type allows arbitrary JSON values to be passed in and out.
Requires `{ :jason, "~> 1.1" }` package: https://github.com/michalmuskala/jason

  - [Bonfire.API.GraphQL.MastoCompatible.Router](Bonfire.API.GraphQL.MastoCompatible.Router.md)
  - [Bonfire.API.GraphQL.Middleware.CollapseErrors](Bonfire.API.GraphQL.Middleware.CollapseErrors.md)
  - [Bonfire.API.GraphQL.Middleware.Debug](Bonfire.API.GraphQL.Middleware.Debug.md)
  - [Bonfire.API.GraphQL.Middleware.EnsureAuthorizedAPIClient](Bonfire.API.GraphQL.Middleware.EnsureAuthorizedAPIClient.md): Absinthe middleware that requires the request to be made by an authenticated user (session, Phoenix.Token bearer, or OAuth2 user token).
  - [Bonfire.API.GraphQL.Middleware.RateLimit](Bonfire.API.GraphQL.Middleware.RateLimit.md): Absinthe middleware that applies rate limiting to specific fields/mutations.
  - [Bonfire.API.GraphQL.Middleware.RenderLists](Bonfire.API.GraphQL.Middleware.RenderLists.md)
  - [Bonfire.API.GraphQL.Page](Bonfire.API.GraphQL.Page.md)
  - [Bonfire.API.GraphQL.PageInfo](Bonfire.API.GraphQL.PageInfo.md): Information about this page's relation to a larger result set

  - [Bonfire.API.GraphQL.Pages](Bonfire.API.GraphQL.Pages.md)
  - [Bonfire.API.GraphQL.Pagination](Bonfire.API.GraphQL.Pagination.md)
  - [Bonfire.API.GraphQL.Phase.MaxDepth](Bonfire.API.GraphQL.Phase.MaxDepth.md): Absinthe phase that refuses a document whose fields nest deeper than `:max_depth` (counting through fragments), before it is validated or resolved. Runs on the parsed document, so a hostile query is never expanded.

  - [Bonfire.API.GraphQL.PlugPipelines](Bonfire.API.GraphQL.PlugPipelines.md)
  - [Bonfire.API.GraphQL.Plugs.GraphQLContext](Bonfire.API.GraphQL.Plugs.GraphQLContext.md): GraphQL Plug to add current user to the context

  - [Bonfire.API.GraphQL.Plugs.Limits](Bonfire.API.GraphQL.Plugs.Limits.md): Refuses abusive requests to the GraphQL endpoint before Absinthe sees them: too many requests from one IP (429), too many queries in one JSON batch (400), and schema introspection by a guest when public introspection is off (401).
  - [Bonfire.API.GraphQL.Plugs.RequireConfirmed](Bonfire.API.GraphQL.Plugs.RequireConfirmed.md): Returns 403 if user email is not confirmed.
  - [Bonfire.API.GraphQL.Plugs.RequireMastoScope](Bonfire.API.GraphQL.Plugs.RequireMastoScope.md): Enforces the OAuth scopes of an access token on the Mastodon-compatible write endpoints (every non-GET/HEAD request), so a token granted only `read` cannot change anything.
  - [Bonfire.API.GraphQL.QueryHelper](Bonfire.API.GraphQL.QueryHelper.md): Helpful functions for preparing to query or test Absinthe applications.
  - [Bonfire.API.GraphQL.ResolveField](Bonfire.API.GraphQL.ResolveField.md): Encapsulates the flow for resolving a field in the absence of
multiple parents.

  - [Bonfire.API.GraphQL.ResolveFields](Bonfire.API.GraphQL.ResolveFields.md): Encapsulates the flow for resolving a field for potentially multiple
parents.

  - [Bonfire.API.GraphQL.ResolvePage](Bonfire.API.GraphQL.ResolvePage.md): Encapsulates the flow of resolving a page in the presence of a
single parent. We also currently use this as a stopgap while we
finish implementing some things, trading speed for correctness.

  - [Bonfire.API.GraphQL.ResolvePages](Bonfire.API.GraphQL.ResolvePages.md): Encapsulates the flow of resolving a page in the presence of a
single parent. We also currently use this as a stopgap while we
finish implementing some things, trading speed for correctness.

  - [Bonfire.API.GraphQL.ResolveRootPage](Bonfire.API.GraphQL.ResolveRootPage.md): Encapsulates the flow of resolving a page in the absence of parents.

  - [Bonfire.API.GraphQL.RestAdapter](Bonfire.API.GraphQL.RestAdapter.md)
  - [Bonfire.API.GraphQL.Router](Bonfire.API.GraphQL.Router.md)
  - [Bonfire.API.GraphQL.RuntimeConfig](Bonfire.API.GraphQL.RuntimeConfig.md)
  - [Bonfire.API.GraphQL.SchemaPipelines](Bonfire.API.GraphQL.SchemaPipelines.md)
  - [Bonfire.API.GraphQL.SchemaUtils](Bonfire.API.GraphQL.SchemaUtils.md)
  - [Bonfire.API.GraphQL.Test.GraphQLAssertions](Bonfire.API.GraphQL.Test.GraphQLAssertions.md)
  - [Bonfire.API.GraphQL.Test.GraphQLFields](Bonfire.API.GraphQL.Test.GraphQLFields.md)
  - [Bonfire.API.GraphQL.UserSocket](Bonfire.API.GraphQL.UserSocket.md)
  - [Bonfire.API.MastoCompat.Accounts](Bonfire.API.MastoCompat.Accounts.md): Reads accounts by id through GraphQL (`characters(ids:)`), for mappers with no GraphQL parent
to select them in: reports, conversations, a boost's booster.

  - [Bonfire.API.MastoCompat.FeedPipeline](Bonfire.API.MastoCompat.FeedPipeline.md): Masto-API preload specs (`feed_preloads/0`, `single_status_preloads/0`): the single source of truth for which associations
the Mastodon read paths preload, reused by the GraphQL resolvers (`social_api_graphql.ex`).

  - [Bonfire.API.MastoCompat.Fragments](Bonfire.API.MastoCompat.Fragments.md): Centralized GraphQL fragments for Mastodon API mapping.
  - [Bonfire.API.MastoCompat.Helpers](Bonfire.API.MastoCompat.Helpers.md): Shared helper functions for Mastodon API mappers.
  - [Bonfire.API.MastoCompat.Mappers.Account](Bonfire.API.MastoCompat.Mappers.Account.md): Maps an account as GraphQL returns it (atom keys) to a Mastodon Account. Runs no query:
counts and `follow_requests_count` are what the query selected, 0 when none.

  - [Bonfire.API.MastoCompat.Mappers.Conversation](Bonfire.API.MastoCompat.Mappers.Conversation.md): Maps a GraphQL conversation (`my_conversations` or `conversation(id:)`, selected with
`Fragments.conversation_fields/0`) to a Mastodon Conversation. It only reads its input.
  - [Bonfire.API.MastoCompat.Mappers.List](Bonfire.API.MastoCompat.Mappers.List.md): Transforms Bonfire Circles to Mastodon List format.
  - [Bonfire.API.MastoCompat.Mappers.MediaAttachment](Bonfire.API.MastoCompat.Mappers.MediaAttachment.md): Maps Bonfire Media objects to Mastodon MediaAttachment format.

  - [Bonfire.API.MastoCompat.Mappers.Mention](Bonfire.API.MastoCompat.Mappers.Mention.md): Maps Bonfire Tag objects (with character associations) to Mastodon Mention format.
  - [Bonfire.API.MastoCompat.Mappers.Notification](Bonfire.API.MastoCompat.Mappers.Notification.md): Maps Bonfire Activity objects to Mastodon Notification format.
  - [Bonfire.API.MastoCompat.Mappers.NotificationGroups](Bonfire.API.MastoCompat.Mappers.NotificationGroups.md): Serializes grouped notification metadata and canonical REST entities.
  - [Bonfire.API.MastoCompat.Mappers.Poll](Bonfire.API.MastoCompat.Mappers.Poll.md): Pure translation of the shared GraphQL poll representation into Mastodon fields.
  - [Bonfire.API.MastoCompat.Mappers.PreviewCard](Bonfire.API.MastoCompat.Mappers.PreviewCard.md): Maps Bonfire Media objects (trending links) to Mastodon PreviewCard format.
  - [Bonfire.API.MastoCompat.Mappers.Report](Bonfire.API.MastoCompat.Mappers.Report.md): Transforms Bonfire Flag objects to Mastodon Report format.
  - [Bonfire.API.MastoCompat.Mappers.Status](Bonfire.API.MastoCompat.Mappers.Status.md): Maps Bonfire Activity/Post objects to Mastodon Status format.
  - [Bonfire.API.MastoCompat.Mappers.Suggestion](Bonfire.API.MastoCompat.Mappers.Suggestion.md): Maps Bonfire User objects to Mastodon Suggestion format.
  - [Bonfire.API.MastoCompat.Mappers.Tag](Bonfire.API.MastoCompat.Mappers.Tag.md): Maps Bonfire Hashtag objects to Mastodon Tag format.
  - [Bonfire.API.MastoCompat.Mappers.Token](Bonfire.API.MastoCompat.Mappers.Token.md): Maps a Boruta OAuth access token (`Boruta.Ecto.Token`) to
`tokenInfo` entity returned by `/api/v1/tokens`.

  - [Bonfire.API.MastoCompat.PaginationHelpers](Bonfire.API.MastoCompat.PaginationHelpers.md): Shared pagination utilities for Mastodon-compatible REST API adapters.
  - [Bonfire.API.MastoCompat.Schemas.Conversation](Bonfire.API.MastoCompat.Schemas.Conversation.md): Mastodon Conversation entity schema definition.
  - [Bonfire.API.MastoCompat.Schemas.List](Bonfire.API.MastoCompat.Schemas.List.md): Schema definition for Mastodon List entity.
  - [Bonfire.API.MastoCompat.Schemas.Notification](Bonfire.API.MastoCompat.Schemas.Notification.md): Mastodon Notification entity schema definition.
  - [Bonfire.API.MastoCompat.Schemas.Poll](Bonfire.API.MastoCompat.Schemas.Poll.md): Mastodon Poll schema - represents a poll attached to a status.
  - [Bonfire.API.MastoCompat.Schemas.Relationship](Bonfire.API.MastoCompat.Schemas.Relationship.md): Mastodon Relationship schema - represents relationship between two accounts
  - [Bonfire.API.MastoCompat.Schemas.Report](Bonfire.API.MastoCompat.Schemas.Report.md): Mastodon Report entity schema definition.
  - [Bonfire.API.MastoCompat.Schemas.Status](Bonfire.API.MastoCompat.Schemas.Status.md): Mastodon Status entity schema definition.
  - [Bonfire.API.MastoCompat.Schemas.Suggestion](Bonfire.API.MastoCompat.Schemas.Suggestion.md): Mastodon Suggestion schema - represents an account suggestion.
  - [Bonfire.API.MastoCompat.Schemas.Tag](Bonfire.API.MastoCompat.Schemas.Tag.md): Mastodon Tag schema - represents a hashtag
  - [Bonfire.API.MastoCompat.Test.MastoClients](Bonfire.API.MastoCompat.Test.MastoClients.md): What each Mastodon client app sends at login and needs back, read from the app's source (link per profile), for tests that replay an app against the API.

  - [Bonfire.API.MastoCompat.Test.MastoFormats](Bonfire.API.MastoCompat.Test.MastoFormats.md): The string formats used in the vendored Mastodon OpenAPI spec that JSV doesn't know (JSV refuses to build a schema with an unknown format), and `uri`, which accepts "" as Mastodon sends it.

  - [Bonfire.API.MastoCompat.Test.MastoSchema](Bonfire.API.MastoCompat.Test.MastoSchema.md): Checks a Mastodon API response entity the way clients read it, for use in tests.
  - [Bonfire.API.MastoCompat.Test.MastoSeed](Bonfire.API.MastoCompat.Test.MastoSeed.md): One scene that fills a user's Mastodon API views (home, thread, notifications, lists, tags), for tests that check response shapes.
  - [Bonfire.API.MastoCompat.Test.ValidateResponse](Bonfire.API.MastoCompat.Test.ValidateResponse.md): A plug for tests, in the `:masto_api` pipeline in the test env only: when enabled, each 200 JSON response of a Mastodon API route is checked against the response schema the Mastodon spec gives for that route (see `Bonfire.API.MastoCompat.Test.MastoSchema.assert_masto_response/3`), and the test making the request fails on any problem. So every test that calls the API checks the shape of what it gets back.
  - [Bonfire.API.MastoCompatible.InstanceAdapter](Bonfire.API.MastoCompatible.InstanceAdapter.md)
  - [Bonfire.API.MastoCompatible.Schema](Bonfire.API.MastoCompatible.Schema.md)
  - [Bonfire.Boundaries](Bonfire.Boundaries.md): 
Bonfire's boundaries framework provides a flexible way to control user access to specific actions and data. It ensures that users can only see and do what they're authorized to.
  - [Bonfire.Boundaries.API.GraphQL](Bonfire.Boundaries.API.GraphQL.md): GraphQL API for Circles (user groups for access control).
  - [Bonfire.Boundaries.API.GraphQLMasto.Adapter](Bonfire.Boundaries.API.GraphQLMasto.Adapter.md): Mutes/Blocks API endpoints for Mastodon-compatible client apps, powered by the GraphQL API
  - [Bonfire.Boundaries.API.GraphQLMasto.Adapter.GraphQL](Bonfire.Boundaries.API.GraphQLMasto.Adapter.GraphQL.md)
  - [Bonfire.Boundaries.API.VisibilityDataloader](Bonfire.Boundaries.API.VisibilityDataloader.md): Dataloader.KV source: each object's Mastodon visibility (`Bonfire.Boundaries.Controlleds.visibility_on_objects/1`), batched per GraphQL request.
  - [Bonfire.Boundaries.Acls](Bonfire.Boundaries.Acls.md): Provides functionality for managing Access Control Lists (ACLs) in the Bonfire system.
  - [Bonfire.Boundaries.Acts.SetBoundaries](Bonfire.Boundaries.Acts.SetBoundaries.md)
  - [Bonfire.Boundaries.Allowlist](Bonfire.Boundaries.Allowlist.md): Generic circle-based allowlist checks for users and instances.
  - [Bonfire.Boundaries.BlockKeywords](Bonfire.Boundaries.BlockKeywords.md)
  - [Bonfire.Boundaries.Blocks](Bonfire.Boundaries.Blocks.md): Handles blocking of users and instances
  - [Bonfire.Boundaries.Blocks.LiveHandler](Bonfire.Boundaries.Blocks.LiveHandler.md)
  - [Bonfire.Boundaries.Circles](Bonfire.Boundaries.Circles.md): Functions to create, query, and manage circles, which are used to group users (for the purpose of control access to various resources).
  - [Bonfire.Boundaries.Circles.LiveHandler](Bonfire.Boundaries.Circles.LiveHandler.md)
  - [Bonfire.Boundaries.ConfigCheck](Bonfire.Boundaries.ConfigCheck.md): Boot-time / CI invariants on the boundary preset configuration.
  - [Bonfire.Boundaries.Controlleds](Bonfire.Boundaries.Controlleds.md): An object is linked to one or more `Acl`s by the `Controlled` multimixin, which pairs an object ID with an ACL ID.
Because it is a multimixin, a given object can have multiple ACLs applied. In the case of overlap, permissions are combined with `false` being prioritised.
  - [Bonfire.Boundaries.Debug](Bonfire.Boundaries.Debug.md): Debug utilities for Bonfire Boundaries.
  - [Bonfire.Boundaries.Dimensions](Bonfire.Boundaries.Dimensions.md): Applies a dimension slug (the options of `:preset_dimensions`, eg. the membership slugs `open`, `local:members`, `on_request` and `invite_only`) to any object, not only a group: a group, an event, a post.
  - [Bonfire.Boundaries.Grants](Bonfire.Boundaries.Grants.md): A grant defines a permission (`value` boolean on a `Verb`) for a subject, within the context of an `Acl`. It defines the access rights for a specific user or circle in relation to a particular action.
  - [Bonfire.Boundaries.ImportOps](Bonfire.Boundaries.ImportOps.md): The import ops for what `bonfire_boundaries` owns: blocks, silences, ghosts (for a person or instance-wide) and circles, in the op role of `Bonfire.Common.ImportModule`. `Bonfire.Common.Import`'s worker hands each queued job to `perform_import/3`.

  - [Bonfire.Boundaries.Integration](Bonfire.Boundaries.Integration.md)
  - [Bonfire.Boundaries.LiveHandler](Bonfire.Boundaries.LiveHandler.md)
  - [Bonfire.Boundaries.Locking.LiveHandler](Bonfire.Boundaries.Locking.LiveHandler.md)
  - [Bonfire.Boundaries.ManagedCircles](Bonfire.Boundaries.ManagedCircles.md): Instance circles that an outside source owns by name prefix, for example one circle per Ghost tier (`ghost_tier:<slug>`) or per paid membership (`membership:<slug>`).
  - [Bonfire.Boundaries.Presets](Bonfire.Boundaries.Presets.md): Helpers for looking up boundary preset metadata (label, icon, description) from config.
  - [Bonfire.Boundaries.Queries](Bonfire.Boundaries.Queries.md): Helpers for writing common boundary-related queries, particularly for applying access control to queries.
  - [Bonfire.Boundaries.Roles](Bonfire.Boundaries.Roles.md):  Roles are groups of verbs associated with permissions. While not stored in the database, they are defined at the configuration level to enhance readability and user experience.
  - [Bonfire.Boundaries.RuntimeConfig](Bonfire.Boundaries.RuntimeConfig.md)
  - [Bonfire.Boundaries.Scaffold](Bonfire.Boundaries.Scaffold.md): Provides functions to create default boundary fixtures for the instance, for users, and for other actors.
  - [Bonfire.Boundaries.Scaffold.DuplicateStereotypeCirclesDataMigration](Bonfire.Boundaries.Scaffold.DuplicateStereotypeCirclesDataMigration.md): Merges the duplicate stereotype circles that concurrent jobs made.
  - [Bonfire.Boundaries.Scaffold.Groups](Bonfire.Boundaries.Scaffold.Groups.md): Creates default boundary setup for a new group (Category with type: :group).
  - [Bonfire.Boundaries.Scaffold.Groups.DataMigration](Bonfire.Boundaries.Scaffold.Groups.DataMigration.md): Backfills the `group_members` stereotype circle for all existing groups (Categories with
`type: :group`) that were created before the scaffold was introduced.
  - [Bonfire.Boundaries.Scaffold.Instance](Bonfire.Boundaries.Scaffold.Instance.md): Provides functions to create default boundary fixtures for the instance.

  - [Bonfire.Boundaries.Scaffold.RemoteBlocksDataMigration](Bonfire.Boundaries.Scaffold.RemoteBlocksDataMigration.md): Makes the blocks that remote actors sent before their blocks denied anything take effect.
  - [Bonfire.Boundaries.Scaffold.Users](Bonfire.Boundaries.Scaffold.Users.md): Reads fixtures in configuration and creates a default boundaries setup for a user

  - [Bonfire.Boundaries.Scaffold.Users.DataMigration](Bonfire.Boundaries.Scaffold.Users.DataMigration.md): Provides batching functionality to insert/update default boundary fixtures for all users.
  - [Bonfire.Boundaries.Scaffold.Users.PreparedBoundaries](Bonfire.Boundaries.Scaffold.Users.PreparedBoundaries.md): This module structures the information about the default boundaries for a newly created user before they are inserted in the database.
It takes care of reading the configuration about the default boundaries and prepare the information for the  Bonfire.Boundaries.Scaffold.Users module.

  - [Bonfire.Boundaries.Summary](Bonfire.Boundaries.Summary.md): View that facilities the querying of objects' boundaries. See `Bonfire.Boundaries.Queries` for how it is used.

  - [Bonfire.Boundaries.VerbGrants](Bonfire.Boundaries.VerbGrants.md): Context module for transforming verb-level permissions between internal and API formats.
Lives in bonfire_boundaries (not bonfire_ui_boundaries) so it can be called from
both UI components and the GraphQL/REST API layer.

  - [Bonfire.Boundaries.Verbs](Bonfire.Boundaries.Verbs.md): Verbs represent actions users can perform, such as reading a post or replying to a message. Each verb has a unique ID and are defined in configuration.
  - [Bonfire.Common](Bonfire.Common.md): 
A library of common utils and helpers used across Bonfire extensions.
  - [Bonfire.Common.AntiSpam](Bonfire.Common.AntiSpam.md): Module to load the service adapter defined inside the configuration.
  - [Bonfire.Common.AntiSpam.Akismet](Bonfire.Common.AntiSpam.Akismet.md): Integration with Akismet.com for spam detection
  - [Bonfire.Common.AntiSpam.BumblebeeAdapter](Bonfire.Common.AntiSpam.BumblebeeAdapter.md): Integration with Bumblebee model(s) for anti-spam detection.

  - [Bonfire.Common.AntiSpam.Mock](Bonfire.Common.AntiSpam.Mock.md): Mock for Anti-spam Provider implementations.
  - [Bonfire.Common.AntiSpam.Provider](Bonfire.Common.AntiSpam.Provider.md): Provider Behaviour for anti-spam detection.
  - [Bonfire.Common.Benchmark](Bonfire.Common.Benchmark.md): Simple way to measure the execution time of functions. It is preferred to use `@decorate` from `Untangle` instead.
  - [Bonfire.Common.Cache](Bonfire.Common.Cache.md): Helpers for caching data and operations.
  - [Bonfire.Common.Cache.Backend](Bonfire.Common.Cache.Backend.md): Low-level dispatch layer between `Bonfire.Common.Cache` and the underlying cache backend.
  - [Bonfire.Common.Cache.BenchmarkHelpers](Bonfire.Common.Cache.BenchmarkHelpers.md): Shared helpers for cache benchmarks (`CacheBackendBenchmark`, `StaticServingBenchmark`, etc.).
  - [Bonfire.Common.Cache.CacheBackendBenchmark](Bonfire.Common.Cache.CacheBackendBenchmark.md): Benchmark comparing cache backends for latency and memory footprint
  - [Bonfire.Common.Cache.DiskLFUCache](Bonfire.Common.Cache.DiskLFUCache.md)
  - [Bonfire.Common.Cache.HTTPPurge](Bonfire.Common.Cache.HTTPPurge.md): Behaviour for HTTP cache purge adapters (Varnish, Nginx, Cloudflare, etc.).
  - [Bonfire.Common.Cache.HTTPPurge.Null](Bonfire.Common.Cache.HTTPPurge.Null.md): No-op HTTP cache purge adapter (default). Used when no CDN/proxy is configured.
  - [Bonfire.Common.Cache.NebulexCoherentCache](Bonfire.Common.Cache.NebulexCoherentCache.md)
  - [Bonfire.Common.Cache.NebulexCoherentCache.Primary](Bonfire.Common.Cache.NebulexCoherentCache.Primary.md): This is the cache for the primary storage.

  - [Bonfire.Common.Cache.NebulexLocalCache](Bonfire.Common.Cache.NebulexLocalCache.md)
  - [Bonfire.Common.Cache.SimpleDiskCache](Bonfire.Common.Cache.SimpleDiskCache.md): A plain filesystem-based cache backend for `Bonfire.Common.Cache.Backend`.
  - [Bonfire.Common.Changelog.Formatter](Bonfire.Common.Changelog.Formatter.md): Keepachangelog formatter, `Versioce.Config.Changelog.formatter/0`, with extra sections for lines that no anchor matches.
  - [Bonfire.Common.Changelog.Github.DataGrabber](Bonfire.Common.Changelog.Github.DataGrabber.md): Datagrabber for changelog generation, `Versioce.Config.Changelog.datagrabber/0`
  - [Bonfire.Common.Config](Bonfire.Common.Config.md): Helpers to get app/extension OTP config, or to override a config key. Basically a wrapper of `Application.get_env/3` and `Application.put_env/3`.
  - [Bonfire.Common.Config.Error](Bonfire.Common.Config.Error.md)
  - [Bonfire.Common.Config.LoadExtensionsConfig](Bonfire.Common.Config.LoadExtensionsConfig.md): Loads instance Settings from DB into Elixir's Config
  - [Bonfire.Common.ConfigModule](Bonfire.Common.ConfigModule.md): A global cache of runtime config modules to be loaded at app startup.

  - [Bonfire.Common.ConfigSettingsRegistration](Bonfire.Common.ConfigSettingsRegistration.md): Shared functionality for registering configuration and settings keys at compile time.

  - [Bonfire.Common.ConfigSettingsRegistry](Bonfire.Common.ConfigSettingsRegistry.md): Registry for configuration and settings keys: every read site of `Bonfire.Common.Config` and `Bonfire.Common.Settings`, and every declaration (`declare_and_get/4`, `Settings.declare_key/2`, `Settings.declare_settings_category/2`), collected at compile time and put together here, one entry per key.
  - [Bonfire.Common.ContextModule](Bonfire.Common.ContextModule.md): Find a context or query module via its schema, backed by a global cache of known modules.

  - [Bonfire.Common.Crypto](Bonfire.Common.Crypto.md)
  - [Bonfire.Common.DatesTimes](Bonfire.Common.DatesTimes.md): Date/time helpers

  - [Bonfire.Common.Docs](Bonfire.Common.Docs.md): Reads the docs and guides shown in the app.
  - [Bonfire.Common.E](Bonfire.Common.E.md): Helper to extract data nested in an object.
  - [Bonfire.Common.Encrypted.Binary](Bonfire.Common.Encrypted.Binary.md): An Ecto field type for a secret: it is encrypted with `Bonfire.Common.Vault` when it is written, and decrypted when it is read, so the column holds only the encrypted bytes. Use it as `field :secret_key, Bonfire.Common.Encrypted.Binary`, on a `:binary` (`bytea`) column.
  - [Bonfire.Common.Enums](Bonfire.Common.Enums.md): Extra functions to manipulate enumerables, basically an extension of `Enum`
  - [Bonfire.Common.EnvConfig](Bonfire.Common.EnvConfig.md): A Want type that reads environment variables and returns them as keyword lists or map(s).
  - [Bonfire.Common.EnvSecrets](Bonfire.Common.EnvSecrets.md): Dependency-free helper to provide secrets via files instead of exposing them in the environment.
  - [Bonfire.Common.Errors](Bonfire.Common.Errors.md): Helpers for handling error messages and exceptions
  - [Bonfire.Common.Extend](Bonfire.Common.Extend.md): Helpers for using and managing the extensibility of Bonfire, such as checking if a module or extension is enabled or hot-swapped, or loading code or docs. See also `Bonfire.Common.Extensions`.

  - [Bonfire.Common.ExtensionBehaviour](Bonfire.Common.ExtensionBehaviour.md): A Global cache of known Behaviours in Bonfire
  - [Bonfire.Common.ExtensionModule](Bonfire.Common.ExtensionModule.md): A global cache of known Bonfire extensions and their metadata.

  - [Bonfire.Common.Extensions](Bonfire.Common.Extensions.md): Helpers for managing Bonfire extensions, e.g., enabling/disabling a module or extension,
or listing available extensions and their metadata.

  - [Bonfire.Common.Extensions.Diff](Bonfire.Common.Extensions.Diff.md): Provides functionality to generate and parse diffs from git repositories.

  - [Bonfire.Common.FeedFilterModule](Bonfire.Common.FeedFilterModule.md): A global registry of modules that can turn a feed filter into query terms.
  - [Bonfire.Common.HTTP](Bonfire.Common.HTTP.md): Module for building and performing HTTP requests.

  - [Bonfire.Common.HTTP.CappedFinch](Bonfire.Common.HTTP.CappedFinch.md): A Tesla adapter over Finch that stops reading a response at a size limit, instead of reading all of it and comparing afterwards.
  - [Bonfire.Common.HTTP.Connection](Bonfire.Common.HTTP.Connection.md): Specifies connection options for HTTP requests

  - [Bonfire.Common.HTTP.Error](Bonfire.Common.HTTP.Error.md): Raised while a streamed response body is read (see `Bonfire.Common.HTTP.get_stream/3`) when the body ends incomplete, so that a halt never stands for a whole body. The `reason` is, for example, `:body_too_large`, `:deadline_exceeded`, `:timeout` or the transport's own error.

  - [Bonfire.Common.HTTP.MetadataEndpointCheck](Bonfire.Common.HTTP.MetadataEndpointCheck.md): Startup task (see `Bonfire.Common.StartupTasks`) that logs a warning when the cloud metadata address (169.254.169.254) accepts a connection from this server.
  - [Bonfire.Common.HTTP.RequestBuilder](Bonfire.Common.HTTP.RequestBuilder.md): Helper functions for building HTTP requests

  - [Bonfire.Common.HTTP.SSRF](Bonfire.Common.HTTP.SSRF.md): Tesla middleware (and, with `attach/1`, a `Req` plugin) that refuses requests to private, loopback and other reserved addresses (Server-Side Request Forgery), using `ReqSSRF.check/2`. If a redirect middleware is added to the client, plug this after it, so every hop is checked.
  - [Bonfire.Common.HTTP.TestServer](Bonfire.Common.HTTP.TestServer.md): A real HTTP server on loopback, for testing code that makes its own requests (through Req, hackney, Finch…) which `Tesla.Mock` can't intercept, e.g. proving that a URL was or wasn't fetched.
  - [Bonfire.Common.Import](Bonfire.Common.Import.md): Importing data into Bonfire: the framework that extensions hook into with `Bonfire.Common.ImportModule`.
  - [Bonfire.Common.Import.CSVSource](Bonfire.Common.Import.CSVSource.md): Stages a CSV list (follows, blocks, ghosts, silences, bookmarks, circles, likes or boosts, see `Bonfire.Common.Import.csv_type/1`), uploaded or from a link, so what it holds is shown before anything is imported, as for any other source of `Bonfire.Common.ImportModule`.
  - [Bonfire.Common.Import.Zip](Bonfire.Common.Import.Zip.md): Reading an uploaded zip for an import source (see `Bonfire.Common.ImportModule`), safely: the zip comes from the person uploading it, so every entry name is checked, and the whole sized, before anything is read, and only the entries a source asks for are ever read or extracted.
  - [Bonfire.Common.ImportModule](Bonfire.Common.ImportModule.md): How an extension hooks into importing (see `Bonfire.Common.Import`), in one or both of two roles. Every callback is optional.
  - [Bonfire.Common.Localise](Bonfire.Common.Localise.md): Various helpers for localisation

  - [Bonfire.Common.Localise.Cldr](Bonfire.Common.Localise.Cldr.md): Provides the core functions to retrieve and manage
the CLDR data that supports formatting and localisation.
  - [Bonfire.Common.Localise.Cldr.AcceptLanguage](Bonfire.Common.Localise.Cldr.AcceptLanguage.md): Parses HTTP `Accept-Language` header values as defined in
[rfc2616](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.4).
  - [Bonfire.Common.Localise.Cldr.Calendar](Bonfire.Common.Localise.Cldr.Calendar.md): Data functions to retrieve localised calendar
information.
  - [Bonfire.Common.Localise.Cldr.Currency](Bonfire.Common.Localise.Cldr.Currency.md)
  - [Bonfire.Common.Localise.Cldr.Date](Bonfire.Common.Localise.Cldr.Date.md)
  - [Bonfire.Common.Localise.Cldr.Date.Interval](Bonfire.Common.Localise.Cldr.Date.Interval.md): Interval formats allow for software to format intervals like "Jan 10-12, 2008" as a
shorter and more natural format than "Jan 10, 2008 - Jan 12, 2008". They are designed
to take a start and end date, time or datetime plus a formatting pattern
and use that information to produce a localized format.
  - [Bonfire.Common.Localise.Cldr.DateTime](Bonfire.Common.Localise.Cldr.DateTime.md)
  - [Bonfire.Common.Localise.Cldr.DateTime.Format](Bonfire.Common.Localise.Cldr.DateTime.Format.md): Manages the Date, TIme and DateTime formats
defined by CLDR.
  - [Bonfire.Common.Localise.Cldr.DateTime.Formatter](Bonfire.Common.Localise.Cldr.DateTime.Formatter.md): Implements the compilation and execution of
date, time and datetime formats.
  - [Bonfire.Common.Localise.Cldr.DateTime.Interval](Bonfire.Common.Localise.Cldr.DateTime.Interval.md): Interval formats allow for software to format intervals like "Jan 10-12, 2008" as a
shorter and more natural format than "Jan 10, 2008 - Jan 12, 2008". They are designed
to take a start and end date, time or datetime plus a formatting pattern
and use that information to produce a localized format.
  - [Bonfire.Common.Localise.Cldr.DateTime.Relative](Bonfire.Common.Localise.Cldr.DateTime.Relative.md)
  - [Bonfire.Common.Localise.Cldr.Interval](Bonfire.Common.Localise.Cldr.Interval.md): Interval formats allow for software to format intervals like "Jan 10-12, 2008" as a
shorter and more natural format than "Jan 10, 2008 - Jan 12, 2008". They are designed
to take a start and end date, time or datetime plus a formatting pattern
and use that information to produce a localized format.
  - [Bonfire.Common.Localise.Cldr.Language](Bonfire.Common.Localise.Cldr.Language.md)
  - [Bonfire.Common.Localise.Cldr.List](Bonfire.Common.Localise.Cldr.List.md): Cldr backend module that formats lists.
  - [Bonfire.Common.Localise.Cldr.Locale](Bonfire.Common.Localise.Cldr.Locale.md): Backend module that provides functions
to define new locales and display human-readable
locale names for presentation purposes.
  - [Bonfire.Common.Localise.Cldr.LocaleDisplay](Bonfire.Common.Localise.Cldr.LocaleDisplay.md): Manages the display name data for language tags
and presents a public API for rendering
display names for locales.
  - [Bonfire.Common.Localise.Cldr.Number](Bonfire.Common.Localise.Cldr.Number.md): Formats numbers and currencies based upon CLDR's decimal formats specification.
  - [Bonfire.Common.Localise.Cldr.Number.Cardinal](Bonfire.Common.Localise.Cldr.Number.Cardinal.md): Implements cardinal plural rules for numbers.

  - [Bonfire.Common.Localise.Cldr.Number.Format](Bonfire.Common.Localise.Cldr.Number.Format.md): Functions to manage the collection of number patterns defined in Cldr.
  - [Bonfire.Common.Localise.Cldr.Number.Formatter.Decimal](Bonfire.Common.Localise.Cldr.Number.Formatter.Decimal.md)
  - [Bonfire.Common.Localise.Cldr.Number.Ordinal](Bonfire.Common.Localise.Cldr.Number.Ordinal.md): Implements ordinal plural rules for numbers.

  - [Bonfire.Common.Localise.Cldr.Number.PluralRule.Range](Bonfire.Common.Localise.Cldr.Number.PluralRule.Range.md): Implements plural rules for ranges
  - [Bonfire.Common.Localise.Cldr.Number.Symbol](Bonfire.Common.Localise.Cldr.Number.Symbol.md)
  - [Bonfire.Common.Localise.Cldr.Number.System](Bonfire.Common.Localise.Cldr.Number.System.md)
  - [Bonfire.Common.Localise.Cldr.Number.Transliterate](Bonfire.Common.Localise.Cldr.Number.Transliterate.md): Transliteration for digits and separators.
  - [Bonfire.Common.Localise.Cldr.Rbnf.NumberSystem](Bonfire.Common.Localise.Cldr.Rbnf.NumberSystem.md): Functions to implement the number system rule-based-number-format rules of CLDR.
  - [Bonfire.Common.Localise.Cldr.Rbnf.Ordinal](Bonfire.Common.Localise.Cldr.Rbnf.Ordinal.md): Functions to implement the ordinal rule-based-number-format rules of CLDR.
  - [Bonfire.Common.Localise.Cldr.Rbnf.Spellout](Bonfire.Common.Localise.Cldr.Rbnf.Spellout.md): Functions to implement the spellout rule-based-number-format rules of CLDR.
  - [Bonfire.Common.Localise.Cldr.Territory](Bonfire.Common.Localise.Cldr.Territory.md)
  - [Bonfire.Common.Localise.Cldr.Time](Bonfire.Common.Localise.Cldr.Time.md)
  - [Bonfire.Common.Localise.Cldr.Time.Interval](Bonfire.Common.Localise.Cldr.Time.Interval.md): Interval formats allow for software to format intervals like "Jan 10-12, 2008" as a
shorter and more natural format than "Jan 10, 2008 - Jan 12, 2008". They are designed
to take a start and end date, time or datetime plus a formatting pattern
and use that information to produce a localized format.
  - [Bonfire.Common.Localise.Cldr.Unit](Bonfire.Common.Localise.Cldr.Unit.md): Supports the CLDR Units definitions which provide for the localization of many
unit types.
  - [Bonfire.Common.Localise.Gettext](Bonfire.Common.Localise.Gettext.md): Default Gettext module
It is recommended to use the more convenient macros in `Bonfire.Common.Localise.Gettext.Helpers` instead.

  - [Bonfire.Common.Localise.Gettext.Coverage](Bonfire.Common.Localise.Gettext.Coverage.md): How much of each language is translated, read from the `coverage.json` that `mix bonfire.localise_coverage` writes next to the catalogues.
  - [Bonfire.Common.Localise.Gettext.Fallback](Bonfire.Common.Localise.Gettext.Fallback.md): Works out, from the catalogues that exist, which base language a regional locale (eg `fr_FR`) falls back to for a string it has not translated.
  - [Bonfire.Common.Localise.Gettext.Helpers](Bonfire.Common.Localise.Gettext.Helpers.md): A module providing Internationalization with a gettext-based API.
  - [Bonfire.Common.Localise.Gettext.Plural](Bonfire.Common.Localise.Gettext.Plural.md): Defines a plural forms module for Gettext that uses CLDR plural rules
https://cldr.unicode.org/index/cldr-spec/plural-rules

  - [Bonfire.Common.Localise.POAnnotator](Bonfire.Common.Localise.POAnnotator.md): Records which pages each translatable string actually appeared on, and writes those URLs into the .po files as translator-visible comments.
  - [Bonfire.Common.Media](Bonfire.Common.Media.md): Helpers for handling images and other media
  - [Bonfire.Common.MemoryMonitor](Bonfire.Common.MemoryMonitor.md): This module implements a GenServer that monitors the memory usage of a process.
It periodically checks the memory consumption.

  - [Bonfire.Common.Mix.Tasks.Helpers](Bonfire.Common.Mix.Tasks.Helpers.md)
  - [Bonfire.Common.Modularity.DeclareHelpers](Bonfire.Common.Modularity.DeclareHelpers.md): Helpers for declaring the existence of an extension (i.e., so it gets included in extension settings and nav).

  - [Bonfire.Common.Module.Override](Bonfire.Common.Module.Override.md): Utility to clone a module under a new name

  - [Bonfire.Common.ModuleAnalyzer](Bonfire.Common.ModuleAnalyzer.md): Common functionality for analyzing the codebase.
  - [Bonfire.Common.Needles](Bonfire.Common.Needles.md): Helpers for handling `Needle` Pointers
  - [Bonfire.Common.Needles.Pointers.Queries](Bonfire.Common.Needles.Pointers.Queries.md): Queries for `Needle` Pointers
  - [Bonfire.Common.Needles.Preload](Bonfire.Common.Needles.Preload.md): Helpers for preloading `Needle` Pointer associations. See also `Bonfire.Common.Repo.Preload`
  - [Bonfire.Common.Needles.Tables](Bonfire.Common.Needles.Tables.md): Helpers for querying `Needle` types/tables
  - [Bonfire.Common.Needles.Tables.Queries](Bonfire.Common.Needles.Tables.Queries.md): Queries for `Bonfire.Common.Needles.Tables`
  - [Bonfire.Common.ObanHelpers](Bonfire.Common.ObanHelpers.md)
  - [Bonfire.Common.ObanPresets](Bonfire.Common.ObanPresets.md): Runtime, admin-switchable throughput presets for the Oban background queues (#1638).
  - [Bonfire.Common.ObanTick](Bonfire.Common.ObanTick.md): An Oban worker that wakes itself up when there is something to do next, instead of running on a fixed schedule.
  - [Bonfire.Common.Opts](Bonfire.Common.Opts.md): Helpers to handle functions' `opts` parameter (usually a `Keyword` list)
  - [Bonfire.Common.Overload](Bonfire.Common.Overload.md): A shared "instance overloaded" signal: one sampler GenServer computes a load level from cheap signals and stores/publishes it, so shedding consumers (the AP 429 plug, the browser fail-whale, etc) all read ONE source of truth and thresholds tune in one place.
  - [Bonfire.Common.PubSub](Bonfire.Common.PubSub.md): Pub/sub helpers for subscribing and broadcasting to topics
  - [Bonfire.Common.PubSub.Event](Bonfire.Common.PubSub.Event.md)
  - [Bonfire.Common.QRCode](Bonfire.Common.QRCode.md): Renders text (usually a link) as a QR code, for a phone to scan: the two-factor setup secret, and anything else handed out in person.
  - [Bonfire.Common.QRCode.PixelFire](Bonfire.Common.QRCode.PixelFire.md): Draws a QR code as pixel art in the colours of Bonfire's logo: the code's dark squares form a fire, with a golden middle, red at its base and around it, and black at its sides and above it, on white.
  - [Bonfire.Common.QRCode.Plain](Bonfire.Common.QRCode.Plain.md): Draws a QR code in plain black and white, without an icon.
  - [Bonfire.Common.QRCode.Style](Bonfire.Common.QRCode.Style.md): How a QR code looks. A module with this behaviour can be the default style, or be asked for by name (see `Bonfire.Common.QRCode`).
  - [Bonfire.Common.QRCode.WithIcon](Bonfire.Common.QRCode.WithIcon.md): Draws a QR code in black and white with an icon in the middle, as part of the image, so that saved and printed copies have it too. Without an icon, it is an ordinary black and white code.
  - [Bonfire.Common.QueryModule](Bonfire.Common.QueryModule.md): Properly query some data using the appropriate module depending on its schema.
Back by a global cache of known query_modules to be queried by their schema, or vice versa.

  - [Bonfire.Common.ReadOnlyRepo](Bonfire.Common.ReadOnlyRepo.md):     An `Ecto.Repo` with no insert/update/delete functions defined

  - [Bonfire.Common.ReindexModule](Bonfire.Common.ReindexModule.md): A global registry of modules that can (re)index a type of object into the search index
(e.g. users, posts), used to backfill the index after enabling search or switching adapters.
  - [Bonfire.Common.ReleaseCheck](Bonfire.Common.ReleaseCheck.md): Finds whether a newer release is out at the stability stage the instance's operator runs, for the update notice in the footer.
  - [Bonfire.Common.Repo](Bonfire.Common.Repo.md): Main Ecto Repo.
  - [Bonfire.Common.Repo.Delete](Bonfire.Common.Repo.Delete.md): Helpers for deleting Ecto data
  - [Bonfire.Common.Repo.Filter](Bonfire.Common.Repo.Filter.md): `query_filter` brings convenience and shortens the boilterplate of ecto queries
  - [Bonfire.Common.Repo.MissingTables](Bonfire.Common.Repo.MissingTables.md): Finds the schemas whose table is missing from the database, for example because the migrations of an extension failed at boot (boot logs a failed migration and carries on).

  - [Bonfire.Common.Repo.Preload](Bonfire.Common.Repo.Preload.md): Helpers for preloading Ecto struct associations

  - [Bonfire.Common.Repo.Utils](Bonfire.Common.Repo.Utils.md): Helper functions for changesets
  - [Bonfire.Common.RepoTemplate](Bonfire.Common.RepoTemplate.md): Common functions useful in Ecto Repos

  - [Bonfire.Common.RuntimeConfig](Bonfire.Common.RuntimeConfig.md): Config and helpers for this library.
  - [Bonfire.Common.SchemaModule](Bonfire.Common.SchemaModule.md): Find a context or query module via its schema, backed by a global cache of known schema modules to be queried by their schema, or vice versa (eg. via ContextModule).

  - [Bonfire.Common.Secret](Bonfire.Common.Secret.md): A secret (an API key, a signing secret) that hides itself: `inspect/1` shows `**redacted**` wherever the secret is, alone, inside a struct, or in the arguments of a crash report or a stacktrace, and it has no JSON encoding (`Jason.encode/1` raises `Protocol.UndefinedError`), nor a string form, so it cannot go into a log line or a response by accident.
  - [Bonfire.Common.Settings](Bonfire.Common.Settings.md): Helpers to get app/extension settings, or to override a config key.
  - [Bonfire.Common.Settings.Baseline](Bonfire.Common.Settings.Baseline.md): What the layers below the instance's stored settings hold, for every key those settings overwrite: the config files, then the environment (`config/runtime.exs`, which fills the app config at boot), then the instance's stored settings, each overwriting the one below in the app config.
  - [Bonfire.Common.Settings.Calm](Bonfire.Common.Settings.Calm.md): The engine behind Bonfire's *calm empowerment* settings pattern: admin-facing tuning surfaces built as three layers of progressive disclosure, all reducing onto the same set of knobs —
  - [Bonfire.Common.Settings.Calm.InstanceTuning](Bonfire.Common.Settings.Calm.InstanceTuning.md): Admin-tunable instance performance settings, as a `Bonfire.Common.Settings.Calm` consumer (plan: postgres-ops-tuning.md › C2) — currently the **Postgres layer**: reload-safe server settings applied live via a whitelisted `ALTER SYSTEM SET` + `pg_reload_conf()` applier.
  - [Bonfire.Common.Settings.Calm.InstanceTuning.DisabledApplier](Bonfire.Common.Settings.Calm.InstanceTuning.DisabledApplier.md): No-op applier: for managed DBs without ALTER SYSTEM rights, and the safe test-env default (a real applier would persist ALTER SYSTEMs into the test DB).
  - [Bonfire.Common.Settings.Calm.InstanceTuning.ElixirApplier](Bonfire.Common.Settings.Calm.InstanceTuning.ElixirApplier.md): The Elixir/app side of `Bonfire.Common.Settings.Calm.InstanceTuning`: applies runtime-mutable app knobs (log levels via `Logger.configure/1`, EctoSparkles query-logging settings via app env — both read at call time, so changes are live).
  - [Bonfire.Common.Settings.Calm.InstanceTuning.PostgresApplier](Bonfire.Common.Settings.Calm.InstanceTuning.PostgresApplier.md): The Postgres side of `Bonfire.Common.Settings.Calm.InstanceTuning`: applies knob changes via `ALTER SYSTEM SET` + `pg_reload_conf()` (reload-safe for `user`/`sighup`-context params; `postmaster` ones persist and show up in `pending_restart/0`).
  - [Bonfire.Common.Settings.IdCutoffs](Bonfire.Common.Settings.IdCutoffs.md): Records and reads per-instance chronological ID cutoffs.
  - [Bonfire.Common.Settings.LiveHandler](Bonfire.Common.Settings.LiveHandler.md)
  - [Bonfire.Common.Settings.LoadInstanceConfig](Bonfire.Common.Settings.LoadInstanceConfig.md): Loads instance Settings (see `Bonfire.Common.Settings`) from DB into OTP config / application env (see `Bonfire.Common.Config`)
  - [Bonfire.Common.Settings.OrderedSubset](Bonfire.Common.Settings.OrderedSubset.md): Works out what an `{:ordered_subset, options}` setting (see `Bonfire.Common.Settings.ValueType`) shows: which of the options, in what order, when some options are fixed.
  - [Bonfire.Common.Settings.ValueType](Bonfire.Common.Settings.ValueType.md): The value types a setting's declaration can name with `type:` (see `Bonfire.Common.Settings.declare_and_get/4`), and the casting and checking that every write of a declared key goes through.
  - [Bonfire.Common.SettingsHookModule](Bonfire.Common.SettingsHookModule.md): A global registry of modules that follow a setting: they process its stored value when it is read (`settings_loaded/2`), and they react when it is written at instance scope (`settings_set/2`). A module implements either callback, or both, besides `settings_hook_paths/0`.
  - [Bonfire.Common.Simulation](Bonfire.Common.Simulation.md): Fake data generators
  - [Bonfire.Common.StartupTask](Bonfire.Common.StartupTask.md): Behaviour for a one-shot startup task run once per boot by `Bonfire.Common.StartupTasks`, AFTER
instance Settings have been loaded into Config (see `Bonfire.Common.Settings.LoadInstanceConfig`).
  - [Bonfire.Common.StartupTasks](Bonfire.Common.StartupTasks.md): Single supervised entry-point for one-shot startup tasks (`Bonfire.Common.StartupTask`) that must run AFTER instance Settings are loaded into Config by `Bonfire.Common.Settings.LoadInstanceConfig`, e.g.
recording ID cutoffs (`Bonfire.Common.Settings.IdCutoffs`), and one-off data rollouts.
  - [Bonfire.Common.StartupTimer](Bonfire.Common.StartupTimer.md): Open the console without starting the app: `iex -S mix run --no-start` or `just imix run --no-start`
  - [Bonfire.Common.Swatches](Bonfire.Common.Swatches.md): A fixed set of named colours (Tailwind's 17 hues), for what has one colour out of a few rather than any colour: a topic, a group or a label.
  - [Bonfire.Common.Telemetry](Bonfire.Common.Telemetry.md): Boot-time wiring for logging/telemetry integrations (OTel, Sentry, Ecto/Oban/LiveView handlers), plus the span-end N+1 reporting handlers.
  - [Bonfire.Common.Telemetry.DiskSpace](Bonfire.Common.Telemetry.DiskSpace.md): Watches the free space of the disks the instance uses, and sets a `{:disk_low, mount}` alarm on OTP's `:alarm_handler` when one has less than its minimum, which `Bonfire.Common.Telemetry.SystemMonitor` reports. The alarm is cleared once the disk has enough space again.
  - [Bonfire.Common.Telemetry.LoadTestCapture](Bonfire.Common.Telemetry.LoadTestCapture.md): On-demand, in-memory capture of ONLY slow DB queries, slow connection checkouts (pool wait), and slow HTTP requests. 
For load testing without drowning in Bonfire's normal logs.
  - [Bonfire.Common.Telemetry.Metrics](Bonfire.Common.Telemetry.Metrics.md)
  - [Bonfire.Common.Telemetry.Storage](Bonfire.Common.Telemetry.Storage.md): Keeps a short in-memory history per metric, so LiveDashboard charts open with context.
  - [Bonfire.Common.Telemetry.StormRecorder](Bonfire.Common.Telemetry.StormRecorder.md): On-demand storm attribution recorder. Start it right before a load experiment (e.g. posting from a many-followers account), it snapshots system state every `interval_ms` into a bounded in-memory ring, auto-stops after its window, and `dump/1` prints a paste-able summary and returns the raw snapshots. Zero cost when not running: the telemetry handlers attach on `start` and DETACH on stop, nothing is measured between runs.
  - [Bonfire.Common.Telemetry.SystemMonitor](Bonfire.Common.Telemetry.SystemMonitor.md): The handler of OTP's `:alarm_handler`, registered by `Bonfire.Common.Telemetry.setup_system_monitor/0`: each alarm set is logged as a warning and, in prod, emailed to the admins (see `send_alert/2`). Alarms come from `os_mon` (see `config :os_mon` for the thresholds; its `disk_almost_full` only for the disks `Bonfire.Common.Telemetry.DiskSpace` watches), from `Bonfire.Common.Telemetry.DiskSpace` (`disk_low`) and from `Bonfire.Common.Overload`.

  - [Bonfire.Common.Test.Interactive](Bonfire.Common.Test.Interactive.md): This utility allows to get the same effect of using
`fcwatch | mix test --stale --listen-on-stdin` to watch for
code changes and run stale tests, but with more control and
without the starting time penalty.
  - [Bonfire.Common.Test.Interactive.Helpers](Bonfire.Common.Test.Interactive.Helpers.md)
  - [Bonfire.Common.Test.Interactive.Observer](Bonfire.Common.Test.Interactive.Observer.md)
  - [Bonfire.Common.TestInstanceRepo](Bonfire.Common.TestInstanceRepo.md): Special Ecto Repo used for federation testing.
  - [Bonfire.Common.Testing](Bonfire.Common.Testing.md)
  - [Bonfire.Common.Testing.InsecurePW](Bonfire.Common.Testing.InsecurePW.md)
  - [Bonfire.Common.Text](Bonfire.Common.Text.md): Helpers for handling plain or rich text (markdown, HTML, etc)
  - [Bonfire.Common.Text.MarkdownBenchmark](Bonfire.Common.Text.MarkdownBenchmark.md): Benchmark for comparing markdown conversion performance using different libraries
and caching strategies.
  - [Bonfire.Common.Text.SanitizeHTML](Bonfire.Common.Text.SanitizeHTML.md)
  - [Bonfire.Common.Text.SanitizeImportedHTML](Bonfire.Common.Text.SanitizeImportedHTML.md): Sanitises the HTML of an article imported from another site (eg. Ghost, WordPress), keeping more of its structure than `Bonfire.Common.Text.SanitizeHTML`: figures and their captions, sections, galleries, `picture`, `details`, audio and video players, superscripts and subscripts, a text's writing direction (`dir`), a link's `rel` tokens, and the source's own card and block classes (`kg-*`, `wp-block-*`, alignment, image size, `language-*`). Everything `SanitizeHTML` allows is allowed too. Anything that could run is removed with its content: scripts, styles, forms and their controls, SVG, iframes, objects and embeds; as are event, `style` and `data-*` attributes, and URLs that aren't web addresses.
  - [Bonfire.Common.Text.SanitizePageHTML](Bonfire.Common.Text.SanitizePageHTML.md): Sanitises the HTML of a page or a section written on this instance: everything `Bonfire.Common.Text.SanitizeImportedHTML` does (its tags, attributes and URLs, and removing anything that could run), except that a `class` keeps every token that looks like a utility class, as the layout of a page is written with them.
  - [Bonfire.Common.TriggerCI](Bonfire.Common.TriggerCI.md): WIP: A module for triggering CI/CD rebuilds across different providers.
Requires explicit provider specification for reliable operation.
  - [Bonfire.Common.Types](Bonfire.Common.Types.md): Helpers for handling the type of objects (structs and more)
  - [Bonfire.Common.URIs](Bonfire.Common.URIs.md): URI/URL/path helpers
  - [Bonfire.Common.Utils](Bonfire.Common.Utils.md): Various very commonly used utility functions for the Bonfire application.
  - [Bonfire.Common.Vault](Bonfire.Common.Vault.md): The vault that encrypts secrets stored in the database, such as an API key a user pastes in (see `Bonfire.Common.Encrypted.Binary`, the field type that uses it). It is started with the app.
  - [Bonfire.Common.Vocabulary](Bonfire.Common.Vocabulary.md): The words the UI uses for a kind of thing, as presets an instance picks from, a user overrides, and an instance extends with its own.
  - [Bonfire.Ecto](Bonfire.Ecto.md): 
`Bonfire.Ecto` contains `Ecto` transactional support as acts for `Bonfire.Epics`
  - [Bonfire.Ecto.Acts.Begin](Bonfire.Ecto.Acts.Begin.md): An Act that enters a transaction unless it senses that it would be futile.

  - [Bonfire.Ecto.Acts.Commit](Bonfire.Ecto.Acts.Commit.md): A placeholder marker used by `Bonfire.Ecto.Acts.Begin` to identify when to commit the transaction.

  - [Bonfire.Ecto.Acts.Delete](Bonfire.Ecto.Acts.Delete.md)
  - [Bonfire.Ecto.Acts.Work](Bonfire.Ecto.Acts.Work.md): An act that performs queued up work in a transaction.
  - [Bonfire.Epics](Bonfire.Epics.md): 
Epics are a extensible way of structuring tasks.
  - [Bonfire.Epics.Act](Bonfire.Epics.Act.md): Represents an individual Act within an Epic.
  - [Bonfire.Epics.Debug](Bonfire.Epics.Debug.md)
  - [Bonfire.Epics.Epic](Bonfire.Epics.Epic.md): Represents and manages an Epic, which is a sequence of Acts to be executed.
  - [Bonfire.Epics.Error](Bonfire.Epics.Error.md)
  - [Bonfire.Epics.Test](Bonfire.Epics.Test.md)
  - [Bonfire.Fail](Bonfire.Fail.md): 
An library for [Bonfire](https://bonfire.cafe/) that contains
  - [Bonfire.Fail.Auth](Bonfire.Fail.Auth.md): A specialized exception module for authentication-related errors in Bonfire applications.
  - [Bonfire.Fail.RuntimeConfig](Bonfire.Fail.RuntimeConfig.md)
  - [Bonfire.Files](Bonfire.Files.md): 
File management extension for Bonfire.  
  - [Bonfire.Files.API.GraphQL](Bonfire.Files.API.GraphQL.md): Files/Media API fields/endpoints for GraphQL
  - [Bonfire.Files.API.GraphQLMasto.Adapter](Bonfire.Files.API.GraphQLMasto.Adapter.md): Media API adapter for Mastodon-compatible client apps.

  - [Bonfire.Files.Acts.AttachMedia](Bonfire.Files.Acts.AttachMedia.md): Saves uploaded files as attachments to the post.
  - [Bonfire.Files.Acts.Delete](Bonfire.Files.Acts.Delete.md): An act that deletes media

  - [Bonfire.Files.Acts.URLPreviews](Bonfire.Files.Acts.URLPreviews.md): Fetch and save metadata of URLs
  - [Bonfire.Files.AddedVersions](Bonfire.Files.AddedVersions.md): Adds the versions of another definition to a Media row that already has a stored file, so one source used as an icon and as a post image is one row.
  - [Bonfire.Files.BannerUploader](Bonfire.Files.BannerUploader.md): Uploader for larger images, for example, a profile page banner.
  - [Bonfire.Files.Blurred](Bonfire.Files.Blurred.md)
  - [Bonfire.Files.CapsuleIntegration.Attacher](Bonfire.Files.CapsuleIntegration.Attacher.md)
  - [Bonfire.Files.DOI](Bonfire.Files.DOI.md)
  - [Bonfire.Files.DataMigrations.BareLinkPreviews](Bonfire.Files.DataMigrations.BareLinkPreviews.md): Removes the link previews saved with nothing to show before 24 November, with their attachment rows, so the next post of each link fetches it again
  - [Bonfire.Files.DataMigrations.FlagPrimaryImageLinks](Bonfire.Files.DataMigrations.FlagPrimaryImageLinks.md): Copies the cover flag that was kept in the metadata of a Media (`metadata["primary_image"]`, `true` or `"true"`) to the `primary_image` column of every link row (`bonfire_files`) of that Media, where it is kept now.
  - [Bonfire.Files.DataMigrations.HashStoredFiles](Bonfire.Files.DataMigrations.HashStoredFiles.md): Records the `original_hash` of the Media uploaded before hashes were recorded, so a new upload of the same bytes reuses their file (see `Bonfire.Files.OriginalHash`).
  - [Bonfire.Files.DataMigrations.MigrateWaffleEraFiles](Bonfire.Files.DataMigrations.MigrateWaffleEraFiles.md): Gives each media Waffle stored (a `path` that isn't a URL, no `file`) the `%Entrepot.Locator{}` of its file, as `Bonfire.Files.LegacyWaffleHelpers.legacy_locator/3` builds it, so its URL, local path and deletion go through its `file` like a new upload's. No file is copied or moved, and `path` stays as it is.
  - [Bonfire.Files.DataMigrations.RetypeLinkAndEmbedPreviews](Bonfire.Files.DataMigrations.RetypeLinkAndEmbedPreviews.md): Types again each link preview saved as `link`, `video/embed` or `audio/embed`, as a new one is typed now (`Bonfire.Files.link_type/2`):
- a news article's oEmbed card (a `rich` iframe of the article) was taken for a player, so it showed in the video feeds and as a player, and becomes a `link`; real players get the same type again;
- a link to a page of a kind (an event, a book, a place…) gets that kind. `Bonfire.Files.DataMigrations.RetypeLinkPreviews` does this too, but an instance that ran it before links got their page's kind kept them as `link`.
  - [Bonfire.Files.DataMigrations.RetypeLinkPreviews](Bonfire.Files.DataMigrations.RetypeLinkPreviews.md): Gives each link preview saved before 25 November the `media_type` a new one gets (`Bonfire.Files.link_type/2`): `link`, `research`, a kind (`book`, `event`, `place`…), `video/embed`, `audio/embed` or `document/embed`, in place of its page's own Open Graph or oEmbed type (`article`, `video`, `rich`, `music.song`…), which stays in its metadata. So the feeds filter on one stored type and never on its metadata.
  - [Bonfire.Files.Definition](Bonfire.Files.Definition.md): Base for the uploaders: checks media types parsed through magic bytes instead of file extensions, which can be modified by the user.
  - [Bonfire.Files.DocumentUploader](Bonfire.Files.DocumentUploader.md)
  - [Bonfire.Files.EmbeddedMetadata](Bonfire.Files.EmbeddedMetadata.md): Finds out whether an image file carries any EXIF, XMP or IPTC block. One reader is used: `exiftool` where `Bonfire.Files.MediaEdit.choose_executable/2` finds it (for its EXIF, XMP and IPTC groups only), else the byte scan below, which needs no tool and decompresses nothing, since a block that is there is enough. They are not both run: on every real JPEG, PNG, WebP and GIF fixture the scan finds nothing that `exiftool` misses (the tests record where they differ). Either can be forced off in a test: `Process.put([:bonfire_files, :choose_executable, "exiftool"], false)`, and the same with `"scan"`.
  - [Bonfire.Files.EmojiUploader](Bonfire.Files.EmojiUploader.md): Uploader for custom emoji. An image bigger than `max_size/0` is shrunk to fit it and stripped of its metadata (a GIF or WebP keeps its frames). One that fits is stripped of its metadata without being re-encoded where `gifsicle` (GIF) or `webpmux` (WebP) is available, else it is stored as it is. SVG is sanitised (see `Bonfire.Files.MediaEdit.sanitize_svg/0`).

  - [Bonfire.Files.ExCmdRunner](Bonfire.Files.ExCmdRunner.md): The `Entrepot.Runner` of Bonfire. It runs a command with `ExCmd`, in a task, with standard error merged into standard output.
  - [Bonfire.Files.Fasp](Bonfire.Files.Fasp.md): Which FASP stores a media: the media side of the FASP glue. The FASP side (the peers, their order, the cache of calls to them) is `Bonfire.Fasp.Client` in bonfire_fasp, reached through `Bonfire.Common.Utils.maybe_apply/3`, so there is no provider when bonfire_fasp is off or absent.

  - [Bonfire.Files.FaspStorage](Bonfire.Files.FaspStorage.md): The Entrepot storage of a file that a media provider (a FASP with `rms`) holds for us. A `Bonfire.Files.Media` row gets a locator for it (`id` is `<Peer id>/<request_id>` of the hold, see `Bonfire.Files.Fasp.locator_id/1`) when its hold turns `:ok` (see `Bonfire.Files.Fasp.check_hold/1`), so pages show it as a file and `/files/redir` resolves it as it does any locator.
  - [Bonfire.Files.FaviconStore](Bonfire.Files.FaviconStore.md)
  - [Bonfire.Files.FeedFilters](Bonfire.Files.FeedFilters.md): Narrows a feed by the media its activities carry: `media_types` keeps what has any of these types, `exclude_media_types` leaves it out, and `"*"` means any media at all.
  - [Bonfire.Files.GraphQL](Bonfire.Files.GraphQL.md)
  - [Bonfire.Files.Hold](Bonfire.Files.Hold.md): A multimixin on `Bonfire.Files.Media`: one row for each peer that was asked to store a copy of a media file. The primary key is `id` (the media's id) and `peer_id`, so there is one hold for each (media, peer). `media.holds` lists them.
  - [Bonfire.Files.IconUploader](Bonfire.Files.IconUploader.md)
  - [Bonfire.Files.ImageHeader](Bonfire.Files.ImageHeader.md): Reads the pixel size an image file declares, from its header bytes, with no tool and no decoding: a PNG (`IHDR`), a JPEG (the first start-of-frame marker, baseline or progressive), a WebP (`VP8 `, `VP8L` or `VP8X`) and a GIF (the logical screen).
  - [Bonfire.Files.ImageUploader](Bonfire.Files.ImageUploader.md): Uploader for larger images, for example, a profile page banner.
  - [Bonfire.Files.InlineMedia](Bonfire.Files.InlineMedia.md): Media an author places in an object's body, rather than only attaching it.
  - [Bonfire.Files.InstanceIconUploader](Bonfire.Files.InstanceIconUploader.md): Uploader for the instance icon used in navigation, favicons, and social previews.
  - [Bonfire.Files.LegacyWaffleHelpers](Bonfire.Files.LegacyWaffleHelpers.md): What the migration of Waffle-era media (a `path` that isn't a URL, no `file`) needs: which uploader stored a row, and the `%Entrepot.Locator{}` of its file. Used by `Bonfire.Files.DataMigrations.MigrateWaffleEraFiles`.

  - [Bonfire.Files.LiveHandler](Bonfire.Files.LiveHandler.md)
  - [Bonfire.Files.LocationMetadata](Bonfire.Files.LocationMetadata.md): Finds out whether a file still carries the location of where it was made: GPS in EXIF, XMP, QuickTime/MP4 atoms and the like.
  - [Bonfire.Files.MaxVersion](Bonfire.Files.MaxVersion.md): The `max` version of an uploaded image: the largest stored file of the row, from which the versions of any definition added later are made.
  - [Bonfire.Files.Media](Bonfire.Files.Media.md)
  - [Bonfire.Files.Media.Queries](Bonfire.Files.Media.Queries.md)
  - [Bonfire.Files.MediaEdit](Bonfire.Files.MediaEdit.md)
  - [Bonfire.Files.MimeTypes](Bonfire.Files.MimeTypes.md)
  - [Bonfire.Files.OriginalHash](Bonfire.Files.OriginalHash.md): The hash of the bytes of an uploaded file, as it arrived and before any transformation, recorded in the Media's `metadata["original_hash"]` so a later upload of the same bytes can reuse the file already stored.
  - [Bonfire.Files.Placeholder](Bonfire.Files.Placeholder.md): The "being prepared" image that `/files/redir` answers while a media provider has not got a file yet (see `Bonfire.Files.Web.UploadRedirectController`): the generated SVG (`svg/0`, its description in the user's language), and a WebP rendered from it for clients that do not take SVG (`placeholder-preparing.webp` in bonfire_ui_common's static images, which the controller redirects to, `webp_url/0`).
  - [Bonfire.Files.Prepare](Bonfire.Files.Prepare.md)
  - [Bonfire.Files.Queues.VideoTranscode](Bonfire.Files.Queues.VideoTranscode.md): WIP https://github.com/bonfire-networks/bonfire-app/issues/920

  - [Bonfire.Files.RemoteChecks](Bonfire.Files.RemoteChecks.md): Checks on a file fetched from a URL that run before the whole file is downloaded, so a refused file costs a few headers or one chunk of bandwidth instead of the whole body.
  - [Bonfire.Files.RemoteMedia](Bonfire.Files.RemoteMedia.md): The local cache of remote media: the files of remote attachments are stored here instead of being linked to at their origin, where `Bonfire.Files.RemoteMediaPresets` says so.
  - [Bonfire.Files.RemoteMediaPresets](Bonfire.Files.RemoteMediaPresets.md): Where the media of other servers is kept, as a consumer of `Bonfire.Common.Settings.Calm` (as `Bonfire.Common.ObanPresets` is).
  - [Bonfire.Files.RemoteMediaWorker](Bonfire.Files.RemoteMediaWorker.md): Stores the file of one remote attachment on its row (see `Bonfire.Files.cache_remote/2`). One job per row, in a queue of its own, so a slow origin holds no other work. A failed fetch is not tried again: the row stays a link to its origin.

  - [Bonfire.Files.RemoteTestServers](Bonfire.Files.RemoteTestServers.md): Real local servers (`Bonfire.Common.HTTP.TestServer`) for the tests of what is fetched from a URL. Each is started for the test that calls it, allowlisted for the SSRF check in the calling process, and reports to the calling process what happened to it: `{tag, :hit}` for each request, and a count of what it sent when it ended, `{tag, :closed, sent}` when a write failed because the client closed the connection and `{tag, :finished, sent}` when it had nothing more to send. That is what shows how far a download got, and that a refusal closed the connection.
  - [Bonfire.Files.ResponsiveImage](Bonfire.Files.ResponsiveImage.md): Resizes images at compile time (when possible) or runtime
  - [Bonfire.Files.Routes](Bonfire.Files.Routes.md)
  - [Bonfire.Files.RuntimeConfig](Bonfire.Files.RuntimeConfig.md)
  - [Bonfire.Files.ServingSize](Bonfire.Files.ServingSize.md): The largest image file the instance serves as it is (the serving size), the upload limit that follows from it (the serving size times a ratio), and the metadata check an image passes to be kept as it was uploaded.
  - [Bonfire.Files.Simulation](Bonfire.Files.Simulation.md)
  - [Bonfire.Files.UriFetcher](Bonfire.Files.UriFetcher.md): The `:entrepot, :uri_fetcher` of Bonfire: fetches the body of a `%URI{}` through `Bonfire.Common.HTTP`, which refuses a private or loopback host (unless allowlisted in `:ssrf_allow_hosts`) on every hop, caps the body size, and here follows a few redirects.
  - [Bonfire.Files.Versions](Bonfire.Files.Versions.md): The files made for one upload by its definition, as `%{version => %{path: path, filename: filename}}`. A version can have any name; `:default` is the file the row is stored under.
  - [Bonfire.Files.VideoUploader](Bonfire.Files.VideoUploader.md)
  - [Bonfire.Mailer](Bonfire.Mailer.md): 
Email delivery is a crucial component of many web applications, including your Bonfire instance. It's used for various purposes such as
  - [Bonfire.Mailer.Behaviour](Bonfire.Mailer.Behaviour.md)
  - [Bonfire.Mailer.Checker](Bonfire.Mailer.Checker.md): Functions for checking the validity of email addresses and domains

  - [Bonfire.Mailer.ConnDebug](Bonfire.Mailer.ConnDebug.md): Connectivity and handshake debugging for simple TCP, TLS/SMTPS (implicit TLS like port 465), or SMTP with STARTTLS (like port 587).
  - [Bonfire.Mailer.PGP](Bonfire.Mailer.PGP.md): Opportunistic PGP/MIME encryption for outgoing emails.
  - [Bonfire.Mailer.PGP.KeyLookup](Bonfire.Mailer.PGP.KeyLookup.md): Looks up PGP public keys for email addresses via WKD and keys.openpgp.org.
  - [Bonfire.Mailer.Render](Bonfire.Mailer.Render.md)
  - [Bonfire.Mailer.RuntimeConfig](Bonfire.Mailer.RuntimeConfig.md)
  - [Bonfire.Mailer.Swoosh](Bonfire.Mailer.Swoosh.md)

- Feature extensions
  - [Bonfire.Articles](Bonfire.Articles.md): Long-form Articles.
  - [Bonfire.Articles.Article](Bonfire.Articles.Article.md): A long-form Article. A `Needle.Virtual` (a DB view over the shared pointers
table, filtered by `table_id`) that reuses the same `PostContent` mixin as
`Bonfire.Data.Social.Post` — so an Article carries a title (`name`), `summary`
and `html_body` exactly like a Post, but is a distinct, indexable type.
  - [Bonfire.Articles.Fake](Bonfire.Articles.Fake.md)
  - [Bonfire.Articles.Integration](Bonfire.Articles.Integration.md)
  - [Bonfire.Articles.PostsToArticlesMigration](Bonfire.Articles.PostsToArticlesMigration.md): Logic for the one-off backfill that converts existing long-form Posts into the
Article type (by flipping their pointer `table_id`). Kept in `lib/` (rather than
inline in the migration file) so it's unit-testable. The migration file delegates
here.
  - [Bonfire.Articles.RuntimeConfig](Bonfire.Articles.RuntimeConfig.md)
  - [Bonfire.Classify](Bonfire.Classify.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Classify.API.Masto.GroupsAdapter](Bonfire.Classify.API.Masto.GroupsAdapter.md): Mastodon-compatible Groups API adapter using GraphQL internal mode.
  - [Bonfire.Classify.API.Masto.GroupsAdapter.GraphQL](Bonfire.Classify.API.Masto.GroupsAdapter.GraphQL.md)
  - [Bonfire.Classify.Appearance](Bonfire.Classify.Appearance.md): The colour and the icon of a group, topic or label (a `Bonfire.Classify.Category`), kept in its own settings (`[:ui, :colour]` and `[:ui, :icon]`, scoped to the category).
  - [Bonfire.Classify.ArchivedOntoPointers.DataMigration](Bonfire.Classify.ArchivedOntoPointers.DataMigration.md): Moves groups archived before 18 October onto their pointers, as archiving does now (`Categories.soft_delete/2`).
  - [Bonfire.Classify.Boundaries](Bonfire.Classify.Boundaries.md): Manages the 4 boundary dimensions for groups:
  1. membership   — who can join
  2. visibility   — who can see/read the group
  3. participation — who can post/interact
  4. default_content_visibility — how posts in the group federate (stored in group settings; used to pre-populate the composer's boundary selector when posting in the group)
  - [Bonfire.Classify.Boundaries.DcvSlugRenameDataMigration](Bonfire.Classify.Boundaries.DcvSlugRenameDataMigration.md): Moves any group whose stored `default_content_visibility` names a renamed slug onto the new name.
  - [Bonfire.Classify.Boundaries.GroupAclSignaturesDataMigration](Bonfire.Classify.Boundaries.GroupAclSignaturesDataMigration.md): Brings existing groups onto the current membership ACL signatures.
  - [Bonfire.Classify.Boundaries.GroupMemberAccessDataMigration](Bonfire.Classify.Boundaries.GroupMemberAccessDataMigration.md): Gives the members of every group the per-group role that lets them read it.
  - [Bonfire.Classify.Boundaries.GroupModeratorsGrantDataMigration](Bonfire.Classify.Boundaries.GroupModeratorsGrantDataMigration.md): Gives the moderators circle of every group its `:moderate` role on the group, so the people listed as a group's moderators can act as moderators of it, settings included.
  - [Bonfire.Classify.Boundaries.LocalCommunityVisibilityDataMigration](Bonfire.Classify.Boundaries.LocalCommunityVisibilityDataMigration.md): Makes the groups made from the `local_community` preset readable on this instance.
  - [Bonfire.Classify.Boundaries.LocalMembersLocalsOnlyDataMigration](Bonfire.Classify.Boundaries.LocalMembersLocalsOnlyDataMigration.md): Makes the groups that only local people may join refuse requests from people on other instances.
  - [Bonfire.Classify.Boundaries.ModeratorsAreMembersDataMigration](Bonfire.Classify.Boundaries.ModeratorsAreMembersDataMigration.md): Makes every existing moderator of a group a member of it.
  - [Bonfire.Classify.Categories](Bonfire.Classify.Categories.md)
  - [Bonfire.Classify.Category](Bonfire.Classify.Category.md)
  - [Bonfire.Classify.Category.Queries](Bonfire.Classify.Category.Queries.md)
  - [Bonfire.Classify.FeedFilters](Bonfire.Classify.FeedFilters.md): Narrows a feed to the activities in the outboxes of groups and their topics, which is what the group pages show, so the "My groups" and "All known groups" presets are one filter each.
  - [Bonfire.Classify.GraphQL.CategoryResolver](Bonfire.Classify.GraphQL.CategoryResolver.md): GraphQL tag/category queries
  - [Bonfire.Classify.GraphQL.ClassifySchema](Bonfire.Classify.GraphQL.ClassifySchema.md)
  - [Bonfire.Classify.LiveHandler](Bonfire.Classify.LiveHandler.md)
  - [Bonfire.Classify.Reindex](Bonfire.Classify.Reindex.md): (Re)indexes groups, topics and other categories into the search index, in batches.
  - [Bonfire.Classify.Routing](Bonfire.Classify.Routing.md): Places a post published by a program (an import, a sync) into a group, or into a topic inside it.
  - [Bonfire.Classify.RuntimeConfig](Bonfire.Classify.RuntimeConfig.md)
  - [Bonfire.Classify.Simulate](Bonfire.Classify.Simulate.md)
  - [Bonfire.Classify.TopicMembersFollow.DataMigration](Bonfire.Classify.TopicMembersFollow.DataMigration.md): Lets members follow the topics of a members-only group that were made before topics got the grant (reported on prod as "Could not follow"). A members-only group's visibility grants nothing, so `:follow` on a topic in it only comes from its members circle, whose role carries none: such a topic could be read and posted in by its members but not followed, even by its moderators.
  - [Bonfire.Classify.Tree](Bonfire.Classify.Tree.md): A mixin used to record parent/child relationships between categories (eg. a topic that belongs to a group) and between objects and categories (eg. a post was published in a topic)
  - [Bonfire.Classify.UntypedMirrors.DataMigration](Bonfire.Classify.UntypedMirrors.DataMigration.md): Puts right the mirrors of remote `Group`s made before 23 August, when `Categories.create_remote/2` set no type: an untyped category is shown as a topic, and those mirrors have whatever boundaries the code of the day gave them, some none at all (so people here can't open them).
  - [Bonfire.Classify.Web.GroupNavigation](Bonfire.Classify.Web.GroupNavigation.md): Preserves the entry page while navigating between a group and its topics.
  - [Bonfire.CommunityRules](Bonfire.CommunityRules.md): 
A new bonfire extension created using [the generator](https://docs.bonfirenetworks.org/create-a-new-extension.html) 
  - [Bonfire.CommunityRules.Changesets](Bonfire.CommunityRules.Changesets.md)
  - [Bonfire.CommunityRules.Export](Bonfire.CommunityRules.Export.md)
  - [Bonfire.CommunityRules.Localise](Bonfire.CommunityRules.Localise.md)
  - [Bonfire.CommunityRules.Qualifier](Bonfire.CommunityRules.Qualifier.md)
  - [Bonfire.CommunityRules.RuntimeConfig](Bonfire.CommunityRules.RuntimeConfig.md)
  - [Bonfire.CommunityRules.TemplateChanges](Bonfire.CommunityRules.TemplateChanges.md): What admins changed in the template of rules, kept apart from the template itself so that a rule they deleted stays deleted, and the rules they didn't touch stay up to date and translated.
  - [Bonfire.CommunityRules.Web.Routes](Bonfire.CommunityRules.Web.Routes.md)
  - [Bonfire.Federate.ActivityPub](Bonfire.Federate.ActivityPub.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Federate.ActivityPub.API.GraphQL](Bonfire.Federate.ActivityPub.API.GraphQL.md): Federation fields: the instances this one knows.
  - [Bonfire.Federate.ActivityPub.ActorDelegation](Bonfire.Federate.ActivityPub.ActorDelegation.md): Which remote signers may publish *as* a local actor through that actor's C2S outbox.
  - [Bonfire.Federate.ActivityPub.Adapter](Bonfire.Federate.ActivityPub.Adapter.md): Adapter functions delegated from the `ActivityPub` Library

  - [Bonfire.Federate.ActivityPub.AdapterUtils](Bonfire.Federate.ActivityPub.AdapterUtils.md)
  - [Bonfire.Federate.ActivityPub.BoundariesMRF](Bonfire.Federate.ActivityPub.BoundariesMRF.md): Filter activities depending on their origin instance, actor, or other criteria
  - [Bonfire.Federate.ActivityPub.DataMigrations.DuplicateRemoteMedia](Bonfire.Federate.ActivityPub.DataMigrations.DuplicateRemoteMedia.md): Removes the copies of a remote media that each `Update` of it made before 27 October: PeerTube sends one each time a video gets views, and with no AP row for it each made another (on bonfire.cafe, 436 to 652 copies of each of 7 videos, all in feeds).
  - [Bonfire.Federate.ActivityPub.DataMigrations.HalfFilledPlaceholders](Bonfire.Federate.ActivityPub.DataMigrations.HalfFilledPlaceholders.md): Makes placeholders that were readied to be filled, and whose post was then never created, placeholders again. Before the fill was undone on a raise (`Bonfire.Federate.ActivityPub.Incoming`), a creation that raised left the placeholder's pointer undeleted, with no row and no place in its thread. On bonfire.cafe (9 of them in December) every like and reply to such a post was then refused.
  - [Bonfire.Federate.ActivityPub.DataMigrations.OwnActorRemoteCopies](Bonfire.Federate.ActivityPub.DataMigrations.OwnActorRemoteCopies.md): Removes copies of our own actors stored as remote objects before 18 November: an actor of ours listed in full in a document from elsewhere (eg. a collection of moderators or subgroups) was stored as someone else's, with nothing of ours behind it, and its URL then found that copy rather than the actor. On bonfire.cafe, the `Bonfire_Networks` group's copy made every incoming `Join` to it fail ("no local group to act on"); `Federation_Bot` had one too.
  - [Bonfire.Federate.ActivityPub.FederationModules](Bonfire.Federate.ActivityPub.FederationModules.md): A automatically-generated global list of federation modules which can queried by activity and/or object type.
  - [Bonfire.Federate.ActivityPub.Import.Archive](Bonfire.Federate.ActivityPub.Import.Archive.md): An account archive zip as an import source (see `Bonfire.Common.ImportModule`): Bonfire's own export, or Mastodon's. One name table covers both, since their file names don't collide (`likes.csv` is Bonfire's, `likes.json` Mastodon's).
  - [Bonfire.Federate.ActivityPub.Import.OutboxOps](Bonfire.Federate.ActivityPub.Import.OutboxOps.md): The import ops for an ActivityPub outbox (posts, and boosts when asked for) and profile, from an account archive or an outbox JSON file, in the op role of `Bonfire.Common.ImportModule`: `Bonfire.Common.Import`'s worker hands each job to `perform_import/3`. The likes and boosts themselves are done by `Bonfire.Social.ImportOps`.

  - [Bonfire.Federate.ActivityPub.Incoming](Bonfire.Federate.ActivityPub.Incoming.md)
  - [Bonfire.Federate.ActivityPub.Instances](Bonfire.Federate.ActivityPub.Instances.md): Federated instances
Context for `Bonfire.Data.ActivityPub.Peer`

  - [Bonfire.Federate.ActivityPub.LiveHandler](Bonfire.Federate.ActivityPub.LiveHandler.md)
  - [Bonfire.Federate.ActivityPub.NodeinfoAdapter](Bonfire.Federate.ActivityPub.NodeinfoAdapter.md)
  - [Bonfire.Federate.ActivityPub.Nomad](Bonfire.Federate.ActivityPub.Nomad.md): Acting as one account, on whichever server it is on.
  - [Bonfire.Federate.ActivityPub.Nomad.GraphQL](Bonfire.Federate.ActivityPub.Nomad.GraphQL.md): What `Nomad`'s two GraphQL transports share (`GraphQL.Local`, in process; `GraphQL.Remote`, over HTTP).
  - [Bonfire.Federate.ActivityPub.Nomad.GraphQL.Local](Bonfire.Federate.ActivityPub.Nomad.GraphQL.Local.md): `Nomad`'s `{:graphql, :local}` transport: our own instance through its GraphQL API, in process, for a local user when the opts ask for it (`nomad_transport: :graphql`). Runs the document the context gave (`graphql: {document, variables}`) against `Bonfire.API.GraphQL.Schema`, as the user, and gives back what its one field resolved to.
  - [Bonfire.Federate.ActivityPub.Nomad.GraphQL.Remote](Bonfire.Federate.ActivityPub.Nomad.GraphQL.Remote.md): `Nomad`'s `{:graphql, :remote}` transport: a user from elsewhere whose server is a Bonfire, through its GraphQL API over HTTP (`/api/graphql`), with the token for it in the opts (`bonfire_graphql_token`). Runs the same document as `GraphQL.Local` does in process (`graphql: {document, variables}`), on their server, and gives back what its one field resolved to.

  - [Bonfire.Federate.ActivityPub.Nomad.Local](Bonfire.Federate.ActivityPub.Nomad.Local.md): `Nomad`'s transport for our own instance, for a local user: runs the local function the context gave, and reads our own database.

  - [Bonfire.Federate.ActivityPub.Nomad.MastoAPI](Bonfire.Federate.ActivityPub.Nomad.MastoAPI.md): `Nomad`'s transport for a user from elsewhere, through their own server's Mastodon API (through Hunter), with the token in the opts (`mastodon_api_token`). Their server is the host of their actor.
  - [Bonfire.Federate.ActivityPub.Outgoing](Bonfire.Federate.ActivityPub.Outgoing.md)
  - [Bonfire.Federate.ActivityPub.Peered](Bonfire.Federate.ActivityPub.Peered.md): Federated actors or objects
Context for `Bonfire.Data.ActivityPub.Peered`
  - [Bonfire.Federate.ActivityPub.RepairCorruptedActorPointers](Bonfire.Federate.ActivityPub.RepairCorruptedActorPointers.md): Repairs ap_objects rows where the pointer_id was corrupted by the incoming.ex
`Enums.id(activity) || Enums.id(object)` fallback bug.
  - [Bonfire.Federate.ActivityPub.RuntimeConfig](Bonfire.Federate.ActivityPub.RuntimeConfig.md)
  - [Bonfire.Federate.ActivityPub.SignatureAlgs](Bonfire.Federate.ActivityPub.SignatureAlgs.md): Reads and saves the HTTP signature algorithms an admin orders in the instance settings, as two lists: those used, most preferred first, and those not used. They are saved as changes to ActivityPub's built-in order (`http_signature_algs: [prefer: …, disabled: …]`, see `ActivityPub.Safety.HTTP.Signatures.signature_algs/1`), so what a later release adds to that order still takes its place.

  - [Bonfire.Federate.ActivityPub.Simulate](Bonfire.Federate.ActivityPub.Simulate.md)
  - [Bonfire.Federate.ActivityPub.Testing.Interop](Bonfire.Federate.ActivityPub.Testing.Interop.md): Dev/test toolkit for probing federation interop against REAL remote instances, and recording what happens as fixtures.
  - [Bonfire.Federate.ActivityPub.Testing.Interop.Events](Bonfire.Federate.ActivityPub.Testing.Interop.Events.md): Event and RSVP interop probes, on top of `Bonfire.Federate.ActivityPub.Testing.Interop`: small clients that act as a person on a Mobilizon, Friendica or Gancio server, and the probes of our side.
  - [Bonfire.Federate.ActivityPub.Testing.Interop.Groups](Bonfire.Federate.ActivityPub.Testing.Interop.Groups.md): Group-specific interop probes, on top of `Bonfire.Federate.ActivityPub.Testing.Interop`.

  - [Bonfire.Federate.ActivityPub.Testing.MastodonApi](Bonfire.Federate.ActivityPub.Testing.MastodonApi.md): A small client for acting as a person on a remote server that speaks the Mastodon-compatible API (Mastodon, GoToSocial, Akkoma, Pleroma, Sharkey, Firefish, Mitra), for the live account tests: look an account up, follow it, read the timelines, post and delete.
  - [Bonfire.Federate.ActivityPub.Testing.Tester](Bonfire.Federate.ActivityPub.Testing.Tester.md): One side of a test's scenario: our own instance, the dance's other instance, an account on a real server, or an app such as Fedify's CLI. A test is written once against these functions, and runs for each tester that can do what it needs.
  - [Bonfire.Federate.ActivityPub.Testing.Tester.FedifyTester](Bonfire.Federate.ActivityPub.Testing.Tester.FedifyTester.md): Fedify's command line tool as a tester: what Fedify makes of what we serve.
  - [Bonfire.Federate.ActivityPub.Testing.Tester.FedifyTester.Inbox](Bonfire.Federate.ActivityPub.Testing.Tester.FedifyTester.Inbox.md): Fedify's ephemeral inbox (`fedify inbox`), following an actor of ours: owns the program's port, keeps all it prints, and answers whether it has said something yet. Start it with `start_supervised`, so it stops (and the program with it) when the test ends.
  - [Bonfire.Federate.ActivityPub.Testing.Tester.NomadTester](Bonfire.Federate.ActivityPub.Testing.Tester.NomadTester.md): An account acting through `Bonfire.Federate.ActivityPub.Nomad`, as Bring your own identity's users will: its actions go through the contexts' `nomad` functions (`Posts.nomad(:publish, ...)`, `Follows.nomad(:follow, ...)`), and its reads through `Nomad`, so a test covers the path real code takes, whichever server the account is on.
  - [Bonfire.Gatherings.APActivityEvents](Bonfire.Gatherings.APActivityEvents.md): Deprecated, until the native refactor: events stored as APActivities, from before `Bonfire.Gatherings.Events` claimed the `Event` type (moved here from `bonfire_social` as it was). Native events are listed by `Bonfire.Gatherings.Events.list_upcoming/1`.
  - [Bonfire.Gatherings.APActivityEventsMigration](Bonfire.Gatherings.APActivityEventsMigration.md): The one-off conversion of events stored as APActivities (their AS2 `Event` json) into native `Bonfire.Gatherings.Event`s, run by a DataMigration. Kept in `lib/` (as `Bonfire.Articles.PostsToArticlesMigration` is) so it can be tested.
  - [Bonfire.Gatherings.API.APActivityEventsGraphQL](Bonfire.Gatherings.API.APActivityEventsGraphQL.md): Events API fields/endpoints for GraphQL. Deprecated: its `event` type reads events stored as APActivities (their AS2 json), so not native `Bonfire.Gatherings.Event`s; to be replaced by an events GraphQL API in `bonfire_gatherings` reading the mixins, and kept as the fallback for when gatherings is not enabled.
  - [Bonfire.Gatherings.API.APActivityEventsMastoAdapter](Bonfire.Gatherings.API.APActivityEventsMastoAdapter.md): Mastodon-compatible Events API adapter using GraphQL.
  - [Bonfire.Gatherings.API.APActivityEventsMastoAdapter.GraphQL](Bonfire.Gatherings.API.APActivityEventsMastoAdapter.GraphQL.md)
  - [Bonfire.Gatherings.Acts.Membership](Bonfire.Gatherings.Acts.Membership.md): Applies who may attend an event (a slug of the `membership` dimension: `open`, `local:members`, `on_request` or `invite_only`) to the event the epic has just stored, inside the same transaction as the insert, so an event whose membership is refused is not stored. It runs before the event is federated, as what is sent of how it takes answers is read from that membership.
  - [Bonfire.Gatherings.Calendar](Bonfire.Gatherings.Calendar.md): An event for calendars: whether it lasts whole days, the "Add to calendar" links of the web calendars, and its iCalendar (ICS) file.

  - [Bonfire.Gatherings.CalendarFeed](Bonfire.Gatherings.CalendarFeed.md): A feed as a calendar to subscribe to: the upcoming events of any feed (the local feed, a person's, ...), as an iCalendar file, which a calendar app fetches again from time to time. Served by `Bonfire.UI.Social.FeedController` for `/feed/:feed_name[/:param]/feed.ics`.

  - [Bonfire.Gatherings.Event](Bonfire.Gatherings.Event.md): A native Event. A `Needle.Virtual` (a DB view over the shared pointers table, filtered by `table_id`) with no columns of its own: every field lives in a reusable mixin (`post_content` for name, summary and body, `time_span` for when, `primary_geolocation` for where, and so on), so deleting it through its pointer keeps it restorable.
  - [Bonfire.Gatherings.Event.Create](Bonfire.Gatherings.Event.Create.md): Builds the initial `Bonfire.Gatherings.Event` changeset for the event-creation epic and registers it for insertion via `Bonfire.Ecto.Acts.Work`.
  - [Bonfire.Gatherings.EventCategories](Bonfire.Gatherings.EventCategories.md): Deprecated, until how a native event holds an FEP-8a8e category is decided (possibly as topics in a scheme): until then the `/events` category chips filter by the hashtag of the same name.
  - [Bonfire.Gatherings.EventInviteGrantDataMigration](Bonfire.Gatherings.EventInviteGrantDataMigration.md): Lets those who can see an event invite to it (`Bonfire.Gatherings.WhoCanInvite.grant_viewers/1`), for the events made or received before that was set on their boundary, without which nobody but the organiser may invite.
  - [Bonfire.Gatherings.EventMembershipDataMigration](Bonfire.Gatherings.EventMembershipDataMigration.md): Gives the events made here before attendance had its own option the `open` membership, so people may still answer them: answering needs the `:join` verb, which only a membership grants.
  - [Bonfire.Gatherings.EventPresets](Bonfire.Gatherings.EventPresets.md): The presets the event composer offers (`event_presets` in `:bonfire_gatherings` config), each bundling who can see the event (a post boundary preset) with who can attend it (a slug of the `membership` dimension).
  - [Bonfire.Gatherings.Events](Bonfire.Gatherings.Events.md): Creating, reading and listing native events (`Bonfire.Gatherings.Event`).
  - [Bonfire.Gatherings.Fake](Bonfire.Gatherings.Fake.md)
  - [Bonfire.Gatherings.Import.Eventbrite](Bonfire.Gatherings.Import.Eventbrite.md): An Eventbrite organiser as an import source: each of its upcoming events comes in as an event.
  - [Bonfire.Gatherings.Import.ICal](Bonfire.Gatherings.Import.ICal.md): An iCalendar file (`.ics`) as an import source, and the op that imports one of its events as an event.
  - [Bonfire.Gatherings.Import.Spektrix](Bonfire.Gatherings.Import.Spektrix.md): A venue that sells its tickets with Spektrix as an import source: each showing (an "instance" of one of its events, as a cinema shows a film many times) comes in as an event.
  - [Bonfire.Gatherings.Import.WebPage](Bonfire.Gatherings.Import.WebPage.md): A web page that describes its events with schema.org JSON-LD (`Event`, `MusicEvent`, `TheaterEvent`…) as an import source: each event on the page comes in as an event.
  - [Bonfire.Gatherings.Integration](Bonfire.Gatherings.Integration.md)
  - [Bonfire.Gatherings.LiveHandler](Bonfire.Gatherings.LiveHandler.md): `create_event` from the composer, as `Bonfire.Poll.LiveHandler` handles `create_poll`.
  - [Bonfire.Gatherings.RSVP.Going](Bonfire.Gatherings.RSVP.Going.md): The answer "going" to an event: a `Needle.Virtual` with an `Edge` (the person as subject, the event as object), as `Bonfire.Data.Social.Like` is. Its count per event comes from the edge total view.
  - [Bonfire.Gatherings.RSVP.Interested](Bonfire.Gatherings.RSVP.Interested.md): The answer "interested" to an event: a `Needle.Virtual` with an `Edge` (the person as subject, the event as object), as `Bonfire.Data.Social.Like` is. Its count per event comes from the edge total view.
  - [Bonfire.Gatherings.RSVP.NotGoing](Bonfire.Gatherings.RSVP.NotGoing.md): The answer "not going" to an event: a `Needle.Virtual` with an `Edge` (the person as subject, the event as object), as `Bonfire.Data.Social.Like` is. It has no public count, so no total view is made for it.
  - [Bonfire.Gatherings.RSVPs](Bonfire.Gatherings.RSVPs.md): Answering an event (going, interested, not going): one answer per person and event, which a new answer replaces. The answers (`Bonfire.Gatherings.RSVP.Going`, `Interested` and `NotGoing`) are each an `Edge` from the person to the event, with the answer's own table id, and at most one per person and event (a unique index across the three). They are seen only by the person who gave them (the `mentions` boundary, as a like is), so the organiser's list reads them without a boundary check.
  - [Bonfire.Gatherings.RSVPs.Federation](Bonfire.Gatherings.RSVPs.Federation.md): Sends a local person's answer to an event hosted elsewhere, as the activity its host reads, to the event's organiser alone.
  - [Bonfire.Gatherings.Reindex](Bonfire.Gatherings.Reindex.md): (Re)indexes events into the search index, in batches, eg. those made before events were indexed.
  - [Bonfire.Gatherings.RemoteEventMembershipDataMigration](Bonfire.Gatherings.RemoteEventMembershipDataMigration.md): Gives events hosted elsewhere the membership their host's document says, where ingest left them without one, or as invite only but still holding the public's grant to `:request`. Either way our people could ask to attend an event that takes no requests, as the boundary alone decides that.
  - [Bonfire.Gatherings.RuntimeConfig](Bonfire.Gatherings.RuntimeConfig.md)
  - [Bonfire.Gatherings.Web.Routes](Bonfire.Gatherings.Web.Routes.md)
  - [Bonfire.Gatherings.WhoCanInvite](Bonfire.Gatherings.WhoCanInvite.md): Who may invite people to an event. It is set as `:invite` grants on the event's own ACL, so whether someone may is one `can?(person, :invite, event)`.
  - [Bonfire.Gatherings.Workers.BustUpcomingEmbed](Bonfire.Gatherings.Workers.BustUpcomingEmbed.md): Drops the saved copies of the upcoming events embed (`Bonfire.Gatherings.Web.WidgetUpcomingEventsLive`), so events that have ended since leave it. Run daily by `Oban.Plugins.Cron`: an event passing changes nothing that would bust them, unlike creating or editing one (`Bonfire.Gatherings.Events`), and a saved copy on disk has no expiry of its own.

  - [Bonfire.Gatherings.Workers.UnindexEnded](Bonfire.Gatherings.Workers.UnindexEnded.md): Takes out of the search index the events that ended longer ago than `[Bonfire.Gatherings.Events, :unindex_ended_after]` (a duration, 30 days by default), so the index holds upcoming and recent events. Run daily by `Oban.Plugins.Cron`.
  - [Bonfire.Geolocate](Bonfire.Geolocate.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Geolocate.API.GraphQLMasto.LocationsAdapter](Bonfire.Geolocate.API.GraphQLMasto.LocationsAdapter.md): Mastodon-compatible Locations API adapter using GraphQL.
  - [Bonfire.Geolocate.API.GraphQLMasto.LocationsAdapter.GraphQL](Bonfire.Geolocate.API.GraphQLMasto.LocationsAdapter.GraphQL.md)
  - [Bonfire.Geolocate.Acts.PrimaryGeolocation](Bonfire.Geolocate.Acts.PrimaryGeolocation.md): Makes a place and sets it as the object's primary geolocation. The place is inserted by `Bonfire.Ecto.Acts.Work` in the same transaction as the object, so an object that fails to be created leaves no place behind. A name or address is geocoded here, before the transaction.
  - [Bonfire.Geolocate.FeedFilters](Bonfire.Geolocate.FeedFilters.md): Narrows a feed to things whose place (the `primary_geolocation` mixin, eg. of an event) is within a radius of a point: `nearby: %{lat: .., long: .., km: .., include_no_place: true}`.
  - [Bonfire.Geolocate.Geocode](Bonfire.Geolocate.Geocode.md)
  - [Bonfire.Geolocate.Geolocation](Bonfire.Geolocate.Geolocation.md)
  - [Bonfire.Geolocate.Geolocations](Bonfire.Geolocate.Geolocations.md)
  - [Bonfire.Geolocate.GraphQL](Bonfire.Geolocate.GraphQL.md)
  - [Bonfire.Geolocate.GraphQL.Hydration](Bonfire.Geolocate.GraphQL.Hydration.md)
  - [Bonfire.Geolocate.LiveHandler](Bonfire.Geolocate.LiveHandler.md)
  - [Bonfire.Geolocate.Places](Bonfire.Geolocate.Places.md)
  - [Bonfire.Geolocate.PrimaryGeolocation](Bonfire.Geolocate.PrimaryGeolocation.md): A mixin for objects (eg profile, post, organisation, event) to define their main location

  - [Bonfire.Geolocate.PrimaryGeolocations](Bonfire.Geolocate.PrimaryGeolocations.md): The main location of any object (eg a profile, a post, an event), kept in the `PrimaryGeolocation` mixin.
  - [Bonfire.Geolocate.Queries](Bonfire.Geolocate.Queries.md)
  - [Bonfire.Geolocate.RuntimeConfig](Bonfire.Geolocate.RuntimeConfig.md)
  - [Bonfire.Geolocate.Simulate](Bonfire.Geolocate.Simulate.md)
  - [Bonfire.Geolocate.ViewerLocation](Bonfire.Geolocate.ViewerLocation.md): Where the viewer is, for things like the "nearby" feed filter.
  - [Bonfire.Geolocate.Web.Routes](Bonfire.Geolocate.Web.Routes.md)
  - [Bonfire.Ghost](Bonfire.Ghost.md): Ghost blog integration for Bonfire.
  - [Bonfire.Ghost.API](Bonfire.Ghost.API.md): Ghost Content API client.
  - [Bonfire.Ghost.AdminAPI](Bonfire.Ghost.AdminAPI.md): Ghost Admin API client.
  - [Bonfire.Ghost.EmbedHelper](Bonfire.Ghost.EmbedHelper.md): Helpers for creating Bonfire thread anchors from Ghost articles.
  - [Bonfire.Ghost.Identities](Bonfire.Ghost.Identities.md): Persistent Ghost↔Bonfire identity links (the `bonfire_ghost_identity` table).
  - [Bonfire.Ghost.LiveHandler](Bonfire.Ghost.LiveHandler.md): Routes `phx-click="Bonfire.Ghost:..."` events for the Ghost settings page.
  - [Bonfire.Ghost.LoginEmailProvider](Bonfire.Ghost.LoginEmailProvider.md): Adapter implementing `Bonfire.Me.LoginEmailProvider` for Ghost CMS.
  - [Bonfire.Ghost.RuntimeConfig](Bonfire.Ghost.RuntimeConfig.md): Runtime configuration for the Ghost extension.
  - [Bonfire.Ghost.SplitAuthorRepair](Bonfire.Ghost.SplitAuthorRepair.md): One-off repair for split Ghost author identities: on an instance where the import provisioned a separate "shell" account per author (holding the Ghost articles + staff identity) while the person also had their own active/login account, this consolidates a pair.
  - [Bonfire.Ghost.Sync.Articles](Bonfire.Ghost.Sync.Articles.md): One-off backfill of **historical** Ghost articles into Bonfire posts.
  - [Bonfire.Ghost.Sync.Members](Bonfire.Ghost.Sync.Members.md): Syncs Ghost members into Bonfire accounts + users + circle memberships.
  - [Bonfire.Ghost.Sync.Tiers](Bonfire.Ghost.Sync.Tiers.md): Syncs Ghost membership tiers into Bonfire circles.
  - [Bonfire.Ghost.TierGate](Bonfire.Ghost.TierGate.md): The single decision point for "may this Ghost member get a login-capable Bonfire account?"
  - [Bonfire.Ghost.TopicBoostDateRepair](Bonfire.Ghost.TopicBoostDateRepair.md): Previews and repairs category boosts whose IDs make imported Ghost articles appear newer than their publication dates.
  - [Bonfire.Ghost.TopicRoutingRepair](Bonfire.Ghost.TopicRoutingRepair.md): Previews, applies, and rolls back a routing-only repair for imported Ghost articles.
  - [Bonfire.Ghost.Web.Plugs.VerifyGhostSignature](Bonfire.Ghost.Web.Plugs.VerifyGhostSignature.md): Verifies the `X-Ghost-Signature` header on incoming Ghost webhook requests.
  - [Bonfire.Ghost.Web.Routes](Bonfire.Ghost.Web.Routes.md): Route definitions for the Ghost extension.

  - [Bonfire.Ghost.Workers.ArticleSyncWorker](Bonfire.Ghost.Workers.ArticleSyncWorker.md): Oban worker for the one-off Ghost **article** backfill.
  - [Bonfire.Ghost.Workers.ArticleWebhookWorker](Bonfire.Ghost.Workers.ArticleWebhookWorker.md): Oban worker that processes Ghost `post.*` webhooks asynchronously, importing
articles as Bonfire posts.
  - [Bonfire.Ghost.Workers.MemberSyncWorker](Bonfire.Ghost.Workers.MemberSyncWorker.md): Oban worker for one-off Ghost member backfills.
  - [Bonfire.Ghost.Workers.MemberWebhookWorker](Bonfire.Ghost.Workers.MemberWebhookWorker.md): Oban worker that processes Ghost `member.*` webhooks asynchronously.
  - [Bonfire.Invite.Links](Bonfire.Invite.Links.md): 
An extension for [Bonfire](https://bonfire.cafe/) to generate invite links
  - [Bonfire.Invite.Links.Integration](Bonfire.Invite.Links.Integration.md)
  - [Bonfire.Invite.Links.Invitations](Bonfire.Invite.Links.Invitations.md): Inviting people to a group or event by name, and sharing a post or article with them (`Bonfire.Invite.Links` is for doing either with a link).
  - [Bonfire.Invite.Links.Invited](Bonfire.Invite.Links.Invited.md): The record of someone being invited by name to a group or event (`Bonfire.Invite.Links.Invitations`): a `Needle.Virtual` with an `Edge`, whose subject is the invited person and whose object is what they are invited to. The subject of its activity is the person who invited, not the edge's.
  - [Bonfire.Invite.Links.LiveHandler](Bonfire.Invite.Links.LiveHandler.md)
  - [Bonfire.Invite.Links.RuntimeConfig](Bonfire.Invite.Links.RuntimeConfig.md)
  - [Bonfire.Invite.Links.Web.Routes](Bonfire.Invite.Links.Web.Routes.md)
  - [Bonfire.InviteLink](Bonfire.InviteLink.md)
  - [Bonfire.Label](Bonfire.Label.md): 
Bonfire.Label is a powerful and flexible extension designed to enhance content moderation and improve online safety. Inspired by the design principles outlined by Prosocial Design (specifically the [Label Misleading Content & Add Links to Reliable Related Content](https://www.prosocialdesign.org/library/label-misleading-content-add-links-to-reliable-related-content) pattern), this library enables the addition of custom labels and descriptions to user-generated posts. 
  - [Bonfire.Label.Acts.LabelObject](Bonfire.Label.Acts.LabelObject.md): Takes an object and label and returns a changeset for labeling that object. 
Implements `Bonfire.Epics.Act`.
  - [Bonfire.Label.ContentLabels](Bonfire.Label.ContentLabels.md)
  - [Bonfire.Label.Fake](Bonfire.Label.Fake.md)
  - [Bonfire.Label.Labelling](Bonfire.Label.Labelling.md)
  - [Bonfire.Label.Labels](Bonfire.Label.Labels.md)
  - [Bonfire.Label.LiveHandler](Bonfire.Label.LiveHandler.md)
  - [Bonfire.Label.RuntimeConfig](Bonfire.Label.RuntimeConfig.md)
  - [Bonfire.Label.Web.Routes](Bonfire.Label.Web.Routes.md)
  - [Bonfire.Me](Bonfire.Me.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Me.API.CharactersDataloader](Bonfire.Me.API.CharactersDataloader.md): `Dataloader.KV` source: characters by id as a reader may see them (`Bonfire.Me.API.GraphQL.characters_by_ids/2`), batched per GraphQL request, so the participants and senders of a page of conversations cost one read instead of one per conversation. Mirrors `Bonfire.Poll.API.VoteStateDataloader`, whose keys also carry the reader.

  - [Bonfire.Me.API.FollowCountsDataloader](Bonfire.Me.API.FollowCountsDataloader.md): `Dataloader.KV` source for `followers_count` and `following_count`: accepted follows per user or
group, batched per request (`Follows.follow_counts_many/1`). Not the `FollowCount` row, which
counts pending requests too.

  - [Bonfire.Me.API.GraphQL](Bonfire.Me.API.GraphQL.md): Account/User related API fields/endpoints for GraphQL
  - [Bonfire.Me.API.GraphQLMasto.Adapter](Bonfire.Me.API.GraphQLMasto.Adapter.md): Account/User related API endpoints for Mastodon-compatible client apps.
  - [Bonfire.Me.API.GraphQLMasto.Adapter.GraphQL](Bonfire.Me.API.GraphQLMasto.Adapter.GraphQL.md)
  - [Bonfire.Me.API.SettingsDataloader](Bonfire.Me.API.SettingsDataloader.md): `Dataloader.KV` source: each user's `Bonfire.Data.Identity.Settings` row (its id is the user's),
batched per GraphQL request, so a field that reads a user setting (`discoverable`) costs one
query per page instead of one per user. Mirrors `Bonfire.Me.API.FollowCountsDataloader`.

  - [Bonfire.Me.Accounts](Bonfire.Me.Accounts.md): An account represents a private identity within the system, and can have many User identities (see `Bonfire.Me.Accounts`). An account usually has an `Bonfire.Data.Identity.Email` and a `Bonfire.Data.Identity.Credential` user for login.

  - [Bonfire.Me.Accounts.ChangeEmailFields](Bonfire.Me.Accounts.ChangeEmailFields.md): A changeset for changing an account's email address
  - [Bonfire.Me.Accounts.ChangePasswordFields](Bonfire.Me.Accounts.ChangePasswordFields.md): A changeset for changing an account's password
  - [Bonfire.Me.Accounts.ConfirmEmailFields](Bonfire.Me.Accounts.ConfirmEmailFields.md): A changeset for confirming an email address
  - [Bonfire.Me.Accounts.ForgotPasswordFields](Bonfire.Me.Accounts.ForgotPasswordFields.md): A changeset for requesting a password reset
  - [Bonfire.Me.Accounts.LoginFields](Bonfire.Me.Accounts.LoginFields.md): A changeset for logging in
  - [Bonfire.Me.Accounts.Queries](Bonfire.Me.Accounts.Queries.md): Queries for `Bonfire.Me.Accounts`
  - [Bonfire.Me.Accounts.SecondFactors](Bonfire.Me.Accounts.SecondFactors.md): Support for second-factor authentication. Powered by `NimbleTOTP`.
  - [Bonfire.Me.Acts.Caretaker](Bonfire.Me.Acts.Caretaker.md): An act that deals with maintaining a `Caretaker` record for a changeset.
  - [Bonfire.Me.Acts.Creator](Bonfire.Me.Acts.Creator.md): An act that deals with maintaining a `Created` record for a changeset.
  - [Bonfire.Me.Archive.LiveHandler](Bonfire.Me.Archive.LiveHandler.md)
  - [Bonfire.Me.Auth.BearerToken](Bonfire.Me.Auth.BearerToken.md): Issues and verifies signed Phoenix.Token bearer tokens.
  - [Bonfire.Me.Auth.URIAuthToken](Bonfire.Me.Auth.URIAuthToken.md): Tokens for URLs that feed readers and downloads fetch without a session cookie (Atom, RSS and ICS feeds, Markdown exports): a `?token=` on the URL stands for the user who got it.
  - [Bonfire.Me.Auth.URIAuthToken.LiveHandler](Bonfire.Me.Auth.URIAuthToken.LiveHandler.md): Events that end the links the user subscribed with (`Bonfire.Me.Auth.URIAuthToken`): one feed's (`reset`, from `Bonfire.UI.Me.ResetSubscriptionLinkLive`) or all of them (`reset_all`, from `Bonfire.UI.Me.ResetSubscriptionLinksLive`).
  - [Bonfire.Me.Characters](Bonfire.Me.Characters.md): Shared helpers for character types (such as User or Category)
  - [Bonfire.Me.DeleteWorker](Bonfire.Me.DeleteWorker.md): Handles queued deletion of a user and its data.
  - [Bonfire.Me.EmailAllowedDomainsLoginProvider](Bonfire.Me.EmailAllowedDomainsLoginProvider.md): Implements `Bonfire.Me.LoginEmailProvider` so that anyone whose email is on the instance's
allowed-domain list can sign up by magic link.
  - [Bonfire.Me.Fake](Bonfire.Me.Fake.md)
  - [Bonfire.Me.Fake.Helpers](Bonfire.Me.Fake.Helpers.md)
  - [Bonfire.Me.Integration](Bonfire.Me.Integration.md)
  - [Bonfire.Me.LoginEmailProvider](Bonfire.Me.LoginEmailProvider.md): Behaviour for extensions that can recognise a login email from an external source and bootstrap a local Bonfire account+user for it.
  - [Bonfire.Me.Mails](Bonfire.Me.Mails.md): Transactional emails: signup confirm, password reset, magic-link sign-in.
Uses `Phoenix.Swoosh` with a shared MJML template.

  - [Bonfire.Me.Mails.EmailView](Bonfire.Me.Mails.EmailView.md): Phoenix view backing `Bonfire.Me.Mails` templates.
  - [Bonfire.Me.Profiles](Bonfire.Me.Profiles.md): Shared helpers for profiles (such as the profile of a User or Category)
  - [Bonfire.Me.Profiles.LiveHandler](Bonfire.Me.Profiles.LiveHandler.md)
  - [Bonfire.Me.RuntimeConfig](Bonfire.Me.RuntimeConfig.md)
  - [Bonfire.Me.SensitiveActions](Bonfire.Me.SensitiveActions.md): Factor-based sudo: resolves opted-in action modules, computes which authentication factors an account must have fresh, and checks or stamps the session's factors map. Proof lives in the session; there is no server-side request state.
  - [Bonfire.Me.SensitiveActions.Action](Bonfire.Me.SensitiveActions.Action.md): Contract for sensitive actions gated by sudo verification. Adopting this behaviour is what opts a module in; request parameters can only resolve to adopters. Execution must re-authorize and defer external effects to a job.
  - [Bonfire.Me.SensitiveActions.ChangeEmail](Bonfire.Me.SensitiveActions.ChangeEmail.md): Changing the account's email address after recent verification, so a signed-in session that merely was left open or borrowed cannot swap the address (the first step of taking an account over by resetting its password). The `target_id` is the new address. The account's other sessions end once it is changed.

  - [Bonfire.Me.SensitiveActions.DeleteAccount](Bonfire.Me.SensitiveActions.DeleteAccount.md): Account deletion after explicit, recently verified confirmation, by either of
  - [Bonfire.Me.SensitiveActions.DeleteData](Bonfire.Me.SensitiveActions.DeleteData.md): Deleting a selection of one's own data (eg. all events, or everything older than a year) after sudo verification, while keeping the profile, its followers and its settings.
  - [Bonfire.Me.SensitiveActions.DeleteUser](Bonfire.Me.SensitiveActions.DeleteUser.md): Profile deletion after sudo verification, by either of
  - [Bonfire.Me.SharedUsers](Bonfire.Me.SharedUsers.md): Enables multiple people to share one identity, by associating one User with many Accounts. Context for `Bonfire.Data.SharedUser`
  - [Bonfire.Me.Users](Bonfire.Me.Users.md): A User represents a visible identity within the system belonging to an Account (see `Bonfire.Me.Accounts`) and having a Profile (see `Bonfire.Me.Profiles`) and a Character identified by a username (see `Bonfire.Me.Characters`).

  - [Bonfire.Me.Users.LiveHandler](Bonfire.Me.Users.LiveHandler.md)
  - [Bonfire.Me.Users.Queries](Bonfire.Me.Users.Queries.md): Queries for `Bonfire.Me.Users`
  - [Bonfire.Me.Users.Reindex](Bonfire.Me.Users.Reindex.md): (Re)indexes all local users into the search index, in batches.
  - [Bonfire.Messages](Bonfire.Messages.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Messages.API.GraphQL](Bonfire.Messages.API.GraphQL.md): Direct messages and conversations (the reader's DM threads) for GraphQL
  - [Bonfire.Messages.API.GraphQLMasto.Adapter](Bonfire.Messages.API.GraphQLMasto.Adapter.md): Conversations/DM API endpoints for Mastodon-compatible client apps
  - [Bonfire.Messages.Fake](Bonfire.Messages.Fake.md)
  - [Bonfire.Messages.Integration](Bonfire.Messages.Integration.md)
  - [Bonfire.Messages.LiveHandler](Bonfire.Messages.LiveHandler.md)
  - [Bonfire.Notify](Bonfire.Notify.md): The extension itself: what it declares, and the VAPID keys web push needs.
  - [Bonfire.Notify.API.GraphQL](Bonfire.Notify.API.GraphQL.md): Push notification GraphQL fields and mutations.
  - [Bonfire.Notify.API.MastoPushAdapter](Bonfire.Notify.API.MastoPushAdapter.md): Mastodon-compatible push subscription API adapter.
  - [Bonfire.Notify.Bells](Bonfire.Notify.Bells.md): Bells: someone asking to be notified about what happens on a person, a group or a thread (`Bonfire.Notify.Data.Bell`).
  - [Bonfire.Notify.Broadcast](Bonfire.Notify.Broadcast.md): Context for admin broadcast announcements.
  - [Bonfire.Notify.Channel](Bonfire.Notify.Channel.md): What a delivery channel has to be able to do, and which ones this instance has.
  - [Bonfire.Notify.Content](Bonfire.Notify.Content.md): What a notification says: one activity turned into the fields a channel puts on the wire.
  - [Bonfire.Notify.Data.Bell](Bonfire.Notify.Data.Bell.md): A bell someone rang on a person, a group or a thread: "notify me about what happens there".
  - [Bonfire.Notify.DataMigrations.FoldNativeDevices](Bonfire.Notify.DataMigrations.FoldNativeDevices.md): Folds the rows of the old `bonfire_notify_native_push_device` table into `bonfire_notify_push_device`, giving each one the per-user subscription that web devices always had.
  - [Bonfire.Notify.Deliveries](Bonfire.Notify.Deliveries.md): Turning "these people, on these devices" into one queued delivery each.
  - [Bonfire.Notify.Digest](Bonfire.Notify.Digest.md): The email digest: one email per account, with what reached each of its personas in its window, in the kinds of notification they left to the digest.
  - [Bonfire.Notify.Email](Bonfire.Notify.Email.md): Email as a delivery channel, for someone who asked to be emailed as things happen.
  - [Bonfire.Notify.EmailContent](Bonfire.Notify.EmailContent.md): A notification's content (`Bonfire.Notify.Content`) as an email: the activity as the feed shows it, through `Bonfire.UI.Social.ActivityLive`'s email template, inside the email layout (`Bonfire.Mailer.Render.templated/4`).
  - [Bonfire.Notify.FanOut](Bonfire.Notify.FanOut.md): Deciding who is still worth notifying, once an activity's recipients are known.
  - [Bonfire.Notify.Live](Bonfire.Notify.Live.md): Delivery to whoever is connected right now: an open page, which shows it as a toast (and, with permission, as an OS pop-up), and the native app's SSE stream.
  - [Bonfire.Notify.LiveHandler](Bonfire.Notify.LiveHandler.md): The events any page can raise for this extension: composing and sending an admin announcement.
  - [Bonfire.Notify.MastoStreaming.EventFormatter](Bonfire.Notify.MastoStreaming.EventFormatter.md): Formats PubSub activity data into Mastodon WebSocket streaming JSON frames.
  - [Bonfire.Notify.Migrations](Bonfire.Notify.Migrations.md): What a fresh install needs: one device table, and the per-user links to it.
  - [Bonfire.Notify.NativePush](Bonfire.Notify.NativePush.md): Registers and manages native APNs/FCM push devices.
  - [Bonfire.Notify.NativePushDevice](Bonfire.Notify.NativePushDevice.md): The native half of `Bonfire.Notify.PushDevice`: its changeset and its vocabulary.
  - [Bonfire.Notify.Preferences](Bonfire.Notify.Preferences.md): Whether a person wants to be told about something, on a given channel.
  - [Bonfire.Notify.PushDevice](Bonfire.Notify.PushDevice.md): One device we can reach, whatever the transport.
  - [Bonfire.Notify.Recipients](Bonfire.Notify.Recipients.md): Who a notification is for: the people a fan-out job names, and by which of their feeds.
  - [Bonfire.Notify.RuntimeConfig](Bonfire.Notify.RuntimeConfig.md): Config and helpers for this library
  - [Bonfire.Notify.UserPushSubscription](Bonfire.Notify.UserPushSubscription.md): One person's subscription to one device: a multimixin linking a user (Pointer) to a `Bonfire.Notify.PushDevice`.
  - [Bonfire.Notify.Web.MastoStreamingWebSocket](Bonfire.Notify.Web.MastoStreamingWebSocket.md): Raw WebSocket transport implementing Mastodon's streaming API at `/api/v1/streaming`.
  - [Bonfire.Notify.Web.Routes](Bonfire.Notify.Web.Routes.md)
  - [Bonfire.Notify.WebPush](Bonfire.Notify.WebPush.md): Manages web push subscriptions and sends notifications using ExNudge.
  - [Bonfire.Notify.WebPushDevice](Bonfire.Notify.WebPushDevice.md): The web half of `Bonfire.Notify.PushDevice`: its changeset, its vocabulary, and the shape ExNudge sends to.
  - [Bonfire.Notify.Worker](Bonfire.Notify.Worker.md): Turns "this activity reached someone's notifications feed" into durable deliveries.
  - [Bonfire.OpenID](Bonfire.OpenID.md): 
Bonfire.OpenID enables your Bonfire instance to act as both:
- **An SSO Client**: Let users log in to Bonfire using external identity providers (using OpenID Connect or OAuth2).
- **An SSO Provider**: Allow other apps to authenticate users using your Bonfire instance as provider (using OpenID Connect or OAuth2).
  - [Bonfire.OpenID.API.MastoTokens.Adapter](Bonfire.OpenID.API.MastoTokens.Adapter.md): OAuth token management endpoints:
- GET  /api/v1/tokens               - list the current user's tokens
- GET  /api/v1/tokens/:id           - get one token
- POST /api/v1/tokens/:id/invalidate - revoke one token
  - [Bonfire.OpenID.Client](Bonfire.OpenID.Client.md)
  - [Bonfire.OpenID.Fake](Bonfire.OpenID.Fake.md)
  - [Bonfire.OpenID.Plugs.AuthRequired](Bonfire.OpenID.Plugs.AuthRequired.md)
  - [Bonfire.OpenID.Plugs.Authorize](Bonfire.OpenID.Plugs.Authorize.md)
  - [Bonfire.OpenID.Plugs.ClientID](Bonfire.OpenID.Plugs.ClientID.md)
  - [Bonfire.OpenID.Provider](Bonfire.OpenID.Provider.md)
  - [Bonfire.OpenID.Provider.AccessTokens](Bonfire.OpenID.Provider.AccessTokens.md): Custom AccessTokens adapter that issues long-lived tokens (1 year) for standard
OAuth scopes (Mastodon-compatible) and short-lived tokens when `offline_access`
scope is requested (standard OAuth 2.0 flow).
  - [Bonfire.OpenID.Provider.CIMD](Bonfire.OpenID.Provider.CIMD.md): Client ID Metadata Documents (CIMD) support.
  - [Bonfire.OpenID.Provider.ClientApps](Bonfire.OpenID.Provider.ClientApps.md)
  - [Bonfire.OpenID.Provider.OAuth](Bonfire.OpenID.Provider.OAuth.md)
  - [Bonfire.OpenID.Provider.Tokens](Bonfire.OpenID.Provider.Tokens.md): Read/manage a user's own OAuth access tokens (backed by Boruta).

  - [Bonfire.OpenID.RuntimeConfig](Bonfire.OpenID.RuntimeConfig.md)
  - [Bonfire.OpenID.Testing](Bonfire.OpenID.Testing.md)
  - [Bonfire.OpenID.Web.Consent](Bonfire.OpenID.Web.Consent.md): Helpers for the OAuth/OpenID scope-consent screen.
  - [Bonfire.OpenID.Web.ErrorRedirect](Bonfire.OpenID.Web.ErrorRedirect.md): Builds the redirect URL for a Boruta authorization `%Error{}`.
  - [Bonfire.OpenID.Web.Routes](Bonfire.OpenID.Web.Routes.md)
  - [Bonfire.OpenID.Web.WebfingerLinks](Bonfire.OpenID.Web.WebfingerLinks.md): Adds this instance's OpenID Connect issuer to each WebFinger answer (OpenID Connect Discovery 1.0, section 2), so a client that knows only someone's handle finds where they sign in. Listed under `webfinger_link_modules` in the `:activity_pub, :instance` config.
  - [Bonfire.Poll](Bonfire.Poll.md): 
An extensions for asking questions, collecting options, and conducting ranked voting on [Bonfire](https://bonfire.cafe/)
  - [Bonfire.Poll.API.GraphQL](Bonfire.Poll.API.GraphQL.md)
  - [Bonfire.Poll.API.GraphQLMasto.Adapter](Bonfire.Poll.API.GraphQLMasto.Adapter.md): Translates Mastodon poll requests into the shared GraphQL API.
  - [Bonfire.Poll.API.VoteStateDataloader](Bonfire.Poll.API.VoteStateDataloader.md): Dataloader.KV source for the poll fields, batched per GraphQL request: each poll's vote state for the viewer (`Votes.preview_vote_state_for_questions/2`) and its choices.
  - [Bonfire.Poll.Acts.Choices.Create](Bonfire.Poll.Acts.Choices.Create.md): Add choice(s) to a question
  - [Bonfire.Poll.Acts.PresetAttrs](Bonfire.Poll.Acts.PresetAttrs.md): Epic act: resolve `:preset_params` (composer L1/L2 choices) into Question
attrs and merge them into `:question_attrs`. Form attrs win over presets,
so L3 (Advanced) overrides take precedence. No-op when `:preset_params`
is absent or empty.

  - [Bonfire.Poll.Choice](Bonfire.Poll.Choice.md)
  - [Bonfire.Poll.Choices](Bonfire.Poll.Choices.md)
  - [Bonfire.Poll.Fake](Bonfire.Poll.Fake.md)
  - [Bonfire.Poll.LiveHandler](Bonfire.Poll.LiveHandler.md)
  - [Bonfire.Poll.Presets](Bonfire.Poll.Presets.md): Named poll-style presets for the composer's Layer 1. Each preset is a
complete configuration: picking one and posting produces a valid poll
without touching Layer 2 or Layer 3. See `.claude/DESIGN.md` for the
three-layer progressive-disclosure rules this module encodes.

  - [Bonfire.Poll.Question](Bonfire.Poll.Question.md)
  - [Bonfire.Poll.Question.Create](Bonfire.Poll.Question.Create.md): Builds the initial `Bonfire.Poll.Question` changeset for the poll-creation
epic and registers it for insertion via `Bonfire.Ecto.Acts.Work`.
  - [Bonfire.Poll.Questions](Bonfire.Poll.Questions.md)
  - [Bonfire.Poll.RuntimeConfig](Bonfire.Poll.RuntimeConfig.md)
  - [Bonfire.Poll.Vote](Bonfire.Poll.Vote.md)
  - [Bonfire.Poll.Votes](Bonfire.Poll.Votes.md)
  - [Bonfire.Poll.Web.Routes](Bonfire.Poll.Web.Routes.md)
  - [Bonfire.Posts](Bonfire.Posts.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Posts.API.MastoAdapter](Bonfire.Posts.API.MastoAdapter.md): Mastodon API adapter for post creation
  - [Bonfire.Posts.API.StatusCountsDataloader](Bonfire.Posts.API.StatusCountsDataloader.md): Dataloader.KV source: posts per user and each user's newest post, batched per request in one query (`Posts.stats_for_users/1`).
  - [Bonfire.Posts.Acts.Posts.Publish](Bonfire.Posts.Acts.Posts.Publish.md): Creates a changeset for publishing a post
  - [Bonfire.Posts.Fake](Bonfire.Posts.Fake.md)
  - [Bonfire.Posts.Integration](Bonfire.Posts.Integration.md)
  - [Bonfire.Posts.LiveHandler](Bonfire.Posts.LiveHandler.md)
  - [Bonfire.Posts.Reindex](Bonfire.Posts.Reindex.md): (Re)indexes posts into the search index, in batches.
  - [Bonfire.Search](Bonfire.Search.md): 
An extension for [Bonfire](https://bonfire.cafe/) to handle
  - [Bonfire.Search.API.GraphQL](Bonfire.Search.API.GraphQL.md): Search API fields/endpoints for GraphQL
  - [Bonfire.Search.API.GraphQLMasto.Adapter](Bonfire.Search.API.GraphQLMasto.Adapter.md): Search API endpoints for Mastodon-compatible client apps.
  - [Bonfire.Search.API.GraphQLMasto.Adapter.GraphQL](Bonfire.Search.API.GraphQLMasto.Adapter.GraphQL.md)
  - [Bonfire.Search.Acts.Queue](Bonfire.Search.Acts.Queue.md): An act that enqueues publish/update/delete requests to meilisearch via an oban job queue.

  - [Bonfire.Search.Adapter](Bonfire.Search.Adapter.md): Behaviour defining the interface for search adapters in Bonfire.
  - [Bonfire.Search.DB](Bonfire.Search.DB.md): Database-based search adapter implementation.
Uses Ecto queries to search across tables directly in the database.

  - [Bonfire.Search.Filters](Bonfire.Search.Filters.md): Search tab rules and `/search` URL building. Filters apply to posts only, so only the Posts tab offers (and keeps) them.
  - [Bonfire.Search.Fuzzy](Bonfire.Search.Fuzzy.md)
  - [Bonfire.Search.HTTP](Bonfire.Search.HTTP.md)
  - [Bonfire.Search.Indexer](Bonfire.Search.Indexer.md)
  - [Bonfire.Search.LiveHandler](Bonfire.Search.LiveHandler.md)
  - [Bonfire.Search.MeiliLib](Bonfire.Search.MeiliLib.md)
  - [Bonfire.Search.RuntimeConfig](Bonfire.Search.RuntimeConfig.md)
  - [Bonfire.Search.Sonic](Bonfire.Search.Sonic.md): Search adapter backed by Sonic (https://github.com/valeriansaliou/sonic).
  - [Bonfire.Search.Stopwords](Bonfire.Search.Stopwords.md): Handles matching of needs & offers

  - [Bonfire.Search.Web.Routes](Bonfire.Search.Web.Routes.md)
  - [Bonfire.Search.Workers.IndexWorker](Bonfire.Search.Workers.IndexWorker.md): Batched Meilisearch indexing that uses Oban itself as the buffer.
  - [Bonfire.Social](Bonfire.Social.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Social.APActivities](Bonfire.Social.APActivities.md): A special type of activity object that stores federated JSON data as-is.
  - [Bonfire.Social.API.GraphQL](Bonfire.Social.API.GraphQL.md): Social API fields/endpoints for GraphQL
  - [Bonfire.Social.API.GraphQLMasto.Adapter](Bonfire.Social.API.GraphQLMasto.Adapter.md): Social API endpoints for Mastodon-compatible client apps.
  - [Bonfire.Social.API.GraphQLMasto.NotificationCandidate](Bonfire.Social.API.GraphQLMasto.NotificationCandidate.md): Internal notification candidate resolved from Bonfire activities.
  - [Bonfire.Social.API.GraphQLMasto.Notifications](Bonfire.Social.API.GraphQLMasto.Notifications.md): Resolves Bonfire notification feed entries into Mastodon API notification candidates.
  - [Bonfire.Social.API.UserInteractionsDataloader](Bonfire.Social.API.UserInteractionsDataloader.md): Dataloader.KV source for batch-loading user interaction states (liked, boosted, bookmarked).
Prevents N+1 queries when loading feed activities in GraphQL.
  - [Bonfire.Social.Activities](Bonfire.Social.Activities.md): Helpers to create or query (though that's usually done through `Bonfire.Social.FeedActivities`) activities, preload relevant associations, and otherwise massage activity-related data.
  - [Bonfire.Social.Acts.Activity](Bonfire.Social.Acts.Activity.md): An Act (as specified by `Bonfire.Epics`) that translates creates an activity for a object (eg. post) or changeset.
  - [Bonfire.Social.Acts.Activity.UnderObject](Bonfire.Social.Acts.Activity.UnderObject.md)
  - [Bonfire.Social.Acts.AntiSpam](Bonfire.Social.Acts.AntiSpam.md): An Act (as specified by `Bonfire.Epics`) that marks the sensitivity level of a object (eg. post) or changeset.
  - [Bonfire.Social.Acts.Federate](Bonfire.Social.Acts.Federate.md): An Act (as specified by `Bonfire.Epics`) that translates an object (eg. a post) or changeset into some jobs for the AP publish worker. Handles creation, update and delete.
  - [Bonfire.Social.Acts.Feeds](Bonfire.Social.Acts.Feeds.md): NOT USED - Finds a list of appropriate feeds into which to post.
  - [Bonfire.Social.Acts.Language](Bonfire.Social.Acts.Language.md): An Act (as specified by `Bonfire.Epics`) that sets the primary language (locale) of an object (e.g., post) or changeset.
  - [Bonfire.Social.Acts.LivePush](Bonfire.Social.Acts.LivePush.md): An Act (as specified by `Bonfire.Epics`) that translates creates an activity for a object (eg. post) or changeset.
  - [Bonfire.Social.Acts.Objects.Delete](Bonfire.Social.Acts.Objects.Delete.md): Delete something + specified associations with a changeset

  - [Bonfire.Social.Acts.PostContents](Bonfire.Social.Acts.PostContents.md): An Act (as specified by `Bonfire.Epics`) that translates creates a the post contents for a object (eg. post) or changeset.
  - [Bonfire.Social.Acts.Sensitivity](Bonfire.Social.Acts.Sensitivity.md): An Act (as specified by `Bonfire.Epics`) that marks the sensitivity level of a object (eg. post) or changeset.
  - [Bonfire.Social.Acts.Threaded](Bonfire.Social.Acts.Threaded.md): An Act (as specified by `Bonfire.Epics`) that sets the thread and/or reply_to for a object (eg. post) or changeset.
  - [Bonfire.Social.Answers](Bonfire.Social.Answers.md): Answers are just another kind of `Bonfire.Social.Pins`, please refer to that module.

  - [Bonfire.Social.Bookmarks](Bonfire.Social.Bookmarks.md): Mutate or query bookmarks (similar to likes but only visible to the creator of the bookmark)
  - [Bonfire.Social.Bookmarks.LiveHandler](Bonfire.Social.Bookmarks.LiveHandler.md)
  - [Bonfire.Social.Boosts](Bonfire.Social.Boosts.md): Mutate, query, and federate boosts (re-sharing an activity or object).
  - [Bonfire.Social.Boosts.LiveHandler](Bonfire.Social.Boosts.LiveHandler.md)
  - [Bonfire.Social.BulkDelete](Bonfire.Social.BulkDelete.md): Deletes many of a user's activities at once, selected with the same filters as a feed.
  - [Bonfire.Social.BulkDeleteWorker](Bonfire.Social.BulkDeleteWorker.md): Runs a bulk delete queued by `Bonfire.Social.BulkDelete.enqueue/4`, on the `deletion` queue.
  - [Bonfire.Social.DataMigrations.SeenToAccountBackfill](Bonfire.Social.DataMigrations.SeenToAccountBackfill.md): Shared backfill logic that maps user-subject Seen edges to the user's account (deleting on unique conflict). Seen is tracked per-account, so any edge whose `subject_id` is a user is a straggler.
  - [Bonfire.Social.Edges](Bonfire.Social.Edges.md): Shared helpers for modules that implemented Edges to mutate or query them, preload relevant associations, etc.
  - [Bonfire.Social.Fake](Bonfire.Social.Fake.md)
  - [Bonfire.Social.FeedActivities](Bonfire.Social.FeedActivities.md): Helpers to create or query a feed's activities.
  - [Bonfire.Social.FeedFilters](Bonfire.Social.FeedFilters.md)
  - [Bonfire.Social.FeedFilters.Atom](Bonfire.Social.FeedFilters.Atom.md): Custom Type to support `:atom` fields in Ecto schemas.
  - [Bonfire.Social.FeedFilters.AtomOrStringList](Bonfire.Social.FeedFilters.AtomOrStringList.md)
  - [Bonfire.Social.FeedFilters.StringList](Bonfire.Social.FeedFilters.StringList.md)
  - [Bonfire.Social.FeedFilters.StringOrGroupsList](Bonfire.Social.FeedFilters.StringOrGroupsList.md): A list of strings (ids or names), as `Bonfire.Social.FeedFilters.StringList`, which can also hold groups of them: a list of lists. How a filter reads groups is its own: eg. `tags` takes one tag from each group.

  - [Bonfire.Social.FeedLoader](Bonfire.Social.FeedLoader.md): Determines the appropriate filters, joins, and/or preloads for feed queries based.
  - [Bonfire.Social.Feeds](Bonfire.Social.Feeds.md): Helpers to create or query (though that's usually done through `Bonfire.Social.FeedActivities`) feeds.
  - [Bonfire.Social.Feeds.Addressing.Backfill](Bonfire.Social.Feeds.Addressing.Backfill.md): One-off backfill for the local/remote feed refactor: RECLASSIFIES legacy origin-feed rows into the new
`(origin × boundary)` buckets so the `feed_id IN [buckets]` read returns all history. SET-BASED, one legacy
feed at a time — no per-row batching (each statement is a `feed_id = X` scan on the existing `(feed_id)` index),
so it avoids the index bloat a delete-per-batch cursor accumulates. Standalone module in `lib/` (NOT in
`priv/repo/migrations/`, so it never auto-runs); invoke by hand in `bin/bonfire remote`
  - [Bonfire.Social.Feeds.Addressing.Fill](Bonfire.Social.Feeds.Addressing.Fill.md): Companion to `Bonfire.Social.Feeds.Addressing.Backfill` (which reclassifies existing legacy rows). This one SYNTHESISES the rows that never existed: old custom-boundary posts by local users got only an outbox+thread row, never a global feed row, so under the addressed `:local` query (`feed_id IN [buckets]`) they would vanish, whereas the legacy OR showed them via its "no subject peer AND no object peer" arm. So for every local-authored activity that has NO local bucket row, add a `local_custom` row (idempotent).
  - [Bonfire.Social.Feeds.Addressing.Rollout](Bonfire.Social.Feeds.Addressing.Rollout.md): One-shot per-instance rollout of write feed-addressing, run once per boot by
`Bonfire.Common.StartupTasks` (see that module for the boot-time contract).
  - [Bonfire.Social.Feeds.LiveHandler](Bonfire.Social.Feeds.LiveHandler.md)
  - [Bonfire.Social.Flags](Bonfire.Social.Flags.md): Flagging functionality
  - [Bonfire.Social.Flags.LiveHandler](Bonfire.Social.Flags.LiveHandler.md)
  - [Bonfire.Social.Graph](Bonfire.Social.Graph.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles
  - [Bonfire.Social.Graph.API.GraphQL](Bonfire.Social.Graph.API.GraphQL.md)
  - [Bonfire.Social.Graph.Aliases](Bonfire.Social.Graph.Aliases.md): Implements aliases (i.e. "also known as") for characters in Bonfire.
  - [Bonfire.Social.Graph.Aliases.LiveHandler](Bonfire.Social.Graph.Aliases.LiveHandler.md)
  - [Bonfire.Social.Graph.Fake](Bonfire.Social.Graph.Fake.md)
  - [Bonfire.Social.Graph.Follows](Bonfire.Social.Graph.Follows.md): Module for handling follow relationships in the Bonfire social graph.

  - [Bonfire.Social.Graph.Follows.LiveHandler](Bonfire.Social.Graph.Follows.LiveHandler.md)
  - [Bonfire.Social.Graph.Integration](Bonfire.Social.Graph.Integration.md)
  - [Bonfire.Social.Graph.RuntimeConfig](Bonfire.Social.Graph.RuntimeConfig.md)
  - [Bonfire.Social.Graph.VerifiedLinksMigration](Bonfire.Social.Graph.VerifiedLinksMigration.md): Logic for the one-off backfill that gives the links verified before `Bonfire.Social.Graph.Aliases` listed the users they are verified for (stored as `true`) their list. Kept in `lib/` (rather than inline in the migration file) so it is unit-testable. The migration file delegates here.
  - [Bonfire.Social.Import.Subscription](Bonfire.Social.Import.Subscription.md): A link kept in sync: a person's import of a file at a link, to be fetched again on a schedule (see `Bonfire.Social.Import.Subscriptions`). It is generic, for any import source that can be staged from a link.
  - [Bonfire.Social.Import.SubscriptionSync](Bonfire.Social.Import.SubscriptionSync.md): The job that fetches one kept link again (`Bonfire.Social.Import.Subscriptions.sync/1`), queued by `Bonfire.Social.Import.SubscriptionsTick` for each subscription that is due, on the `import` queue.
  - [Bonfire.Social.Import.Subscriptions](Bonfire.Social.Import.Subscriptions.md): The links people keep in sync (`Bonfire.Social.Import.Subscription`): saving one when an import from a link asks for it, and finding a person's.

  - [Bonfire.Social.Import.SubscriptionsTick](Bonfire.Social.Import.SubscriptionsTick.md): Wakes up when a kept link is due to be fetched again (see `Bonfire.Common.ObanTick`): `run_due/0` queues one `Bonfire.Social.Import.SubscriptionSync` job for each subscription that is due, and the next tick is one smallest interval in use from then, so each sync is at most that late. Creating a subscription, or changing its interval, moves the tick earlier when the subscription is due sooner. Run daily by `Oban.Plugins.Cron` as well, which restarts the chain if it was lost.
  - [Bonfire.Social.ImportOps](Bonfire.Social.ImportOps.md): The import ops for what `bonfire_social` owns: follows, likes, boosts and bookmarks, in the op role of `Bonfire.Common.ImportModule`. `Bonfire.Common.Import`'s worker hands each queued job to `perform_import/3`.

  - [Bonfire.Social.Likes](Bonfire.Social.Likes.md): Mutate, query, and federate likes (indicating appreciation for an activity or object).
  - [Bonfire.Social.Likes.LiveHandler](Bonfire.Social.Likes.LiveHandler.md)
  - [Bonfire.Social.LivePush](Bonfire.Social.LivePush.md): Telling whoever has this open, right now.
  - [Bonfire.Social.Localise](Bonfire.Social.Localise.md): Registers this extension's runtime-derived strings for gettext extraction, at compile time.
  - [Bonfire.Social.Marker](Bonfire.Social.Marker.md): Canonical per-account reading position for a feed, shared by the web UI and
the Mastodon-compatible markers API.
  - [Bonfire.Social.Markers](Bonfire.Social.Markers.md): Reading positions (markers) per account and feed, shared between the web UI
and the Mastodon-compatible markers API (`/api/v1/markers`).
  - [Bonfire.Social.Media](Bonfire.Social.Media.md): Provides aggregated trending links grouped by URL with engagement metrics.
  - [Bonfire.Social.Moderations](Bonfire.Social.Moderations.md): Records of moderation actions, for the moderation log.
  - [Bonfire.Social.Notifications](Bonfire.Social.Notifications.md): Notification categories, and the per-user preferences that filter them.
  - [Bonfire.Social.Objects](Bonfire.Social.Objects.md): Generic helpers for querying and mutating objects.
  - [Bonfire.Social.Objects.LiveHandler](Bonfire.Social.Objects.LiveHandler.md)
  - [Bonfire.Social.Objects.Render](Bonfire.Social.Objects.Render.md): Renders an object (and optionally its reply tree) as markdown or HTML, for download/export and for serialising a thread into other formats (e.g. the Zenodo metadata in `bonfire_open_science`).
  - [Bonfire.Social.Pins](Bonfire.Social.Pins.md): Mutate or query pins (which make an activity or object appear at the beginning of feeds or other lists).
  - [Bonfire.Social.Pins.LiveHandler](Bonfire.Social.Pins.LiveHandler.md)
  - [Bonfire.Social.PostContents](Bonfire.Social.PostContents.md): Query, manipulate, and federate post contents. See also `Bonfire.Social.Posts` for directly handling posts.
  - [Bonfire.Social.QuoteAuthorizationWorker](Bonfire.Social.QuoteAuthorizationWorker.md): Checks the quote authorization of an incoming post, which has to be fetched from the quoted author's server, so that receiving the post doesn't wait for it. See `Bonfire.Social.Quotes.apply_authorization_check/2`.
  - [Bonfire.Social.Quotes](Bonfire.Social.Quotes.md): Handles quote post requests and approvals following FEP-044f.
  - [Bonfire.Social.Requests](Bonfire.Social.Requests.md): Handles social requests (e.g. follows requests), including creating, accepting, ignoring, and managing requests.

  - [Bonfire.Social.Requests.LiveHandler](Bonfire.Social.Requests.LiveHandler.md)
  - [Bonfire.Social.RestrictedContent](Bonfire.Social.RestrictedContent.md): What someone who may find an object but not read it (the `discover` role: `:see` without `:read`) is shown of it, wherever it is shown: its name and summary, and of its media only the one flagged as its primary image (a cover), never its body or other media, whatever its type; and why the rest isn't shown. The web's card (`Bonfire.UI.Social.RestrictedContentLive`) and the API's statuses (`Bonfire.API.MastoCompat.Mappers.Status`) both take it from here, so neither shows more than the other.
  - [Bonfire.Social.RuntimeConfig](Bonfire.Social.RuntimeConfig.md)
  - [Bonfire.Social.Seen](Bonfire.Social.Seen.md): Track seen/unseen status of things (usually `Activities`).
  - [Bonfire.Social.Tags](Bonfire.Social.Tags.md): Helpers for tagging things. Mostly wrappers around functions in `Bonfire.Tag` and `Bonfire.Classify` extensions.
  - [Bonfire.Social.Threads](Bonfire.Social.Threads.md): Handle mutating and querying discussion threads and replies.
  - [Bonfire.Social.Threads.LiveHandler](Bonfire.Social.Threads.LiveHandler.md)
  - [Bonfire.Social.TrendingLinksCacheWorker](Bonfire.Social.TrendingLinksCacheWorker.md): Oban worker that warms the trending links cache periodically.
  - [Bonfire.Tag](Bonfire.Tag.md): 
An extension for [Bonfire](https://bonfire.cafe/) that handles tagging posts or other things:
- @ mentions 
- #hashtags
- others (e.g. with a Category from Bonfire.Classify or a location from Bonfire.Geolocate)
  - [Bonfire.Tag.API.GraphQLMasto.Adapter](Bonfire.Tag.API.GraphQLMasto.Adapter.md): Mastodon-compatible Tag API endpoints powered by the GraphQL API.
  - [Bonfire.Tag.API.GraphQLMasto.Adapter.GraphQL](Bonfire.Tag.API.GraphQLMasto.Adapter.GraphQL.md)
  - [Bonfire.Tag.Acts.Tag](Bonfire.Tag.Acts.Tag.md): An act that optionally tags an object. 
  - [Bonfire.Tag.Application](Bonfire.Tag.Application.md)
  - [Bonfire.Tag.Autocomplete](Bonfire.Tag.Autocomplete.md): Functions to lookup and autocomplete tag names
  - [Bonfire.Tag.FeedFilters](Bonfire.Tag.FeedFilters.md): Narrows a feed by what its objects are tagged with, given as ids, as hashtag names, or as a mix of both.
  - [Bonfire.Tag.GraphQL.TagResolver](Bonfire.Tag.GraphQL.TagResolver.md): GraphQL tag/category queries
  - [Bonfire.Tag.GraphQL.TagSchema](Bonfire.Tag.GraphQL.TagSchema.md)
  - [Bonfire.Tag.Hashtag](Bonfire.Tag.Hashtag.md): A virtual schema used for hashtags
  - [Bonfire.Tag.LiveHandler](Bonfire.Tag.LiveHandler.md)
  - [Bonfire.Tag.Queries](Bonfire.Tag.Queries.md): Queries for `Bonfire.Tag`
  - [Bonfire.Tag.Reindex](Bonfire.Tag.Reindex.md): (Re)indexes hashtags into the search index, in batches.
  - [Bonfire.Tag.RuntimeConfig](Bonfire.Tag.RuntimeConfig.md)
  - [Bonfire.Tag.Simulate](Bonfire.Tag.Simulate.md)
  - [Bonfire.Tag.Tagged](Bonfire.Tag.Tagged.md): A mixin used for associating tags with an object
  - [Bonfire.Tag.TextContent.Formatter](Bonfire.Tag.TextContent.Formatter.md)
  - [Bonfire.Tag.TextContent.Process](Bonfire.Tag.TextContent.Process.md)
  - [Bonfire.Tag.Web.Routes](Bonfire.Tag.Web.Routes.md)
  - [Bonfire.Tags.Acts.AutoBoost](Bonfire.Tags.Acts.AutoBoost.md): An act that optionally boosts an activity as a category. This is a way to auto-post in a category/group when tagged (and the author has permission).
  - [Bonfire.Translation](Bonfire.Translation.md): 
An extension for [Bonfire](https://bonfire.cafe/) that translates posts into the reader's language.
  - [Bonfire.Translation.Behaviour](Bonfire.Translation.Behaviour.md): Behaviour for translation adapters.
  - [Bonfire.Translation.DeepL](Bonfire.Translation.DeepL.md): Translation adapter for DeepL.
  - [Bonfire.Translation.LibreTranslate](Bonfire.Translation.LibreTranslate.md): Translation adapter for LibreTranslate.
  - [Bonfire.Translation.LiveHandler](Bonfire.Translation.LiveHandler.md)
  - [Bonfire.Translation.RuntimeConfig](Bonfire.Translation.RuntimeConfig.md)
  - [Bonfire.WordPress](Bonfire.WordPress.md): 
Import a WordPress articles into Bonfire from its API or an export file (Tools → Export, a WXR file, which also imports post bodies from the site's REST API if it is still online).
  - [Bonfire.WordPress.API](Bonfire.WordPress.API.md): A WordPress site's public REST API (`/wp-json/wp/v2/`), which needs no key for published posts. Requests go through `Bonfire.Common.HTTP`, so the SSRF guard applies.

  - [Bonfire.WordPress.Identities](Bonfire.WordPress.Identities.md): Which user here each of a WordPress site's authors is (the `bonfire_wordpress_author` table), so a sync can bring an author's posts in as the user an export import made for them. The site's REST API names a post's author by id only, never by email, which is what the export import finds or makes users by.
  - [Bonfire.WordPress.Import.WXR](Bonfire.WordPress.Import.WXR.md): A WordPress export file (WXR, from Tools → Export) as an import source, and the op that imports one of its posts.
  - [Bonfire.WordPress.Import.WXR.Handler](Bonfire.WordPress.Import.WXR.Handler.md): The `Saxy` event handler for `Bonfire.WordPress.Import.WXR`: collects one `<item>` at a time (its fields and `wp:postmeta`), and passes it to `WXR.handle_item/2` when the item ends. Comments inside an item are skipped for now.

  - [Bonfire.WordPress.Posts](Bonfire.WordPress.Posts.md): Importing WordPress posts, wherever they come from: an export file (`Bonfire.WordPress.Import.WXR`), and later the site's REST API or a ping from it. Each source turns what it has into a normalised post and calls `import_post/2`, as Ghost's sync, webhooks and embed all go through `Bonfire.Ghost.EmbedHelper.import_article/2`.

  - [Bonfire.WordPress.RemovalCheck](Bonfire.WordPress.RemovalCheck.md): Run hourly by `Oban.Plugins.Cron`: queues a check for posts gone from the configured WordPress site when one is due, every `[:bonfire_wordpress, :removal_check_every]` (a duration, a day by default), see `Bonfire.WordPress.Sync.check_removals/0`. Running more often than any interval it can be set to is what lets that interval be configured, at an hour's precision; a run that isn't due only reads two settings.

  - [Bonfire.WordPress.RuntimeConfig](Bonfire.WordPress.RuntimeConfig.md)
  - [Bonfire.WordPress.Sync](Bonfire.WordPress.Sync.md): Keeps an imported WordPress site in sync: the site pings Bonfire through WordPress's "update services" (Settings > Writing), on publishing or editing a post, and Bonfire fetches what changed since its last sync through the site's REST API (`Bonfire.WordPress.API`), importing each post with `Bonfire.WordPress.Posts.import_post/2`.
  - [Bonfire.WordPress.Takeover.Media](Bonfire.WordPress.Takeover.Media.md): Stores the files of a WordPress site's imported `Media` here, at takeover, from a copy of the site's uploads folder on the server (see `run/2`).
  - [Bonfire.WordPress.Uploads](Bonfire.WordPress.Uploads.md): The uploads a WordPress post shows in its body, as entries for `Bonfire.WordPress.Posts.import_post/2` (its `images`), whether they come from an export's attachments (`Bonfire.WordPress.Import.WXR`) or the site's media API (`Bonfire.WordPress.API`): one entry per upload, at the largest size the post shows it, with each `src` that shows it, every URL of its sizes, and its alt text, caption and description.

  - [Bonfire.WordPress.Web.Routes](Bonfire.WordPress.Web.Routes.md): Routes for the WordPress extension.
  - [Bonfire.WordPress.XMLRPC](Bonfire.WordPress.XMLRPC.md): The XML-RPC that WordPress's "update services" send (Settings > Writing on the site): `weblogUpdates.ping(site name, home URL)` and `weblogUpdates.extendedPing(site name, home URL, changed URL, feed URL)`, and the answers they expect.

- Federation
  - [ActivityPub](ActivityPub.md): 
An Elixir library that enables a Phoenix app to federate with the fediverse over [ActivityPub](https://www.w3.org/TR/activitypub/). It is the federation layer used by [Bonfire](https://bonfirenetworks.org) and [kazarma](https://kazar.ma/), and it is built to be used by other apps too.
  - [ActivityPub.Actor](ActivityPub.Actor.md): An ActivityPub Actor type and functions for dealing with actors.
  - [ActivityPub.C2S](ActivityPub.C2S.md): Handles ActivityPub Client-to-Server (C2S) protocol.
  - [ActivityPub.Config](ActivityPub.Config.md)
  - [ActivityPub.Config.Error](ActivityPub.Config.Error.md)
  - [ActivityPub.Federator](ActivityPub.Federator.md)
  - [ActivityPub.Federator.APPublisher](ActivityPub.Federator.APPublisher.md)
  - [ActivityPub.Federator.Adapter](ActivityPub.Federator.Adapter.md): Contract for ActivityPub module adapters

  - [ActivityPub.Federator.Fetcher](ActivityPub.Federator.Fetcher.md): Handles fetching AS2 objects from remote instances.

  - [ActivityPub.Federator.Forwarder](ActivityPub.Federator.Forwarder.md): Inbox forwarding (ActivityPub 7.1.2): a reply that reaches us in one of our users' threads is passed on to their followers on other servers, who would otherwise see the post but not the conversation under it. So are an `Update` and a `Delete` of such a reply, and the `Delete` of a quote authorization that one of our users' posts was given (FEP-044f), so that those who got the post learn that its quote is no longer approved.
  - [ActivityPub.Federator.HTTP](ActivityPub.Federator.HTTP.md): Module for building and performing HTTP requests.

  - [ActivityPub.Federator.HTTP.CappedFinch](ActivityPub.Federator.HTTP.CappedFinch.md): A Tesla adapter over Finch that stops reading a response at a size limit, instead of reading all of it and comparing afterwards.
  - [ActivityPub.Federator.HTTP.Connection](ActivityPub.Federator.HTTP.Connection.md): Specifies connection options for HTTP requests

  - [ActivityPub.Federator.HTTP.RateLimit](ActivityPub.Federator.HTTP.RateLimit.md): Rate limit middleware for Tesla using Hammer 7.
  - [ActivityPub.Federator.HTTP.RateLimitSnooze](ActivityPub.Federator.HTTP.RateLimitSnooze.md)
  - [ActivityPub.Federator.HTTP.RequestBuilder](ActivityPub.Federator.HTTP.RequestBuilder.md): Helper functions for building HTTP requests

  - [ActivityPub.Federator.HTTP.RetryAfter](ActivityPub.Federator.HTTP.RetryAfter.md): Takes into account the Retry-After header returned by the server when the rate limit is exceeded.
  - [ActivityPub.Federator.HTTP.SignFetch](ActivityPub.Federator.HTTP.SignFetch.md): Signs a GET with the actor's key, for each request the stack sends, including each redirect hop.
  - [ActivityPub.Federator.HTTP.TLSFallback](ActivityPub.Federator.HTTP.TLSFallback.md): Repeats a request whose TLS 1.3 handshake `:ssl` refused with `unexpected_message`, through `Tesla.Adapter.Mint` with TLS 1.3 middlebox compatibility mode off. It remembers the host (`ActivityPub.Instances.get_host_cache/2`, key `:tls_compat`), so later requests to it go through Mint directly.
  - [ActivityPub.Federator.HTTP.Tesla](ActivityPub.Federator.HTTP.Tesla.md)
  - [ActivityPub.Federator.NestedObjects](ActivityPub.Federator.NestedObjects.md): Stores the objects nested in the fields of another object (an event's `location`, a recipe's `instrument`, a service's `generator`) as objects of their own, and leaves their AP ids in the fields, so the document stays plain ActivityPub and a reader loads each by id.
  - [ActivityPub.Federator.NestedObjects.Terms](ActivityPub.Federator.NestedObjects.Terms.md): Which fields of a document hold objects that `ActivityPub.Federator.NestedObjects` stores as objects of their own.
  - [ActivityPub.Federator.PendingFollows](ActivityPub.Federator.PendingFollows.md): Sends one of our Follows once more when it is still pending a few minutes after its delivery.
  - [ActivityPub.Federator.Publisher](ActivityPub.Federator.Publisher.md): Defines the contract used by federation implementations to publish messages to
their peers.
# TODO: why not use `APPublisher` directly instead?

  - [ActivityPub.Federator.Transformer](ActivityPub.Federator.Transformer.md): This module normalises outgoing data to conform with AS2/AP specs
and handles incoming objects and activities

  - [ActivityPub.Federator.WebFinger](ActivityPub.Federator.WebFinger.md): Serves and fetches data (mainly actor URI) necessary for federation when only the username and host is known.
  - [ActivityPub.Federator.Worker](ActivityPub.Federator.Worker.md): What every Oban job that makes federation requests needs: waiting when rate limited, and cancelling what a retry would not change, with the reason for Federation Status to show.
  - [ActivityPub.Federator.Worker.ReceiverHelpers](ActivityPub.Federator.Worker.ReceiverHelpers.md): Shared helpers for all incoming federation receiver workers.
  - [ActivityPub.Federator.Worker.ReceiverRouter](ActivityPub.Federator.Worker.ReceiverRouter.md): Routes incoming ActivityPub docs to the correct receiver worker module/queue.
  - [ActivityPub.Federator.Workers.PublisherWorker](ActivityPub.Federator.Workers.PublisherWorker.md)
  - [ActivityPub.Federator.Workers.ReceiverFollowsWorker](ActivityPub.Federator.Workers.ReceiverFollowsWorker.md)
  - [ActivityPub.Federator.Workers.ReceiverMentionsWorker](ActivityPub.Federator.Workers.ReceiverMentionsWorker.md)
  - [ActivityPub.Federator.Workers.ReceiverUnverifiedWorker](ActivityPub.Federator.Workers.ReceiverUnverifiedWorker.md)
  - [ActivityPub.Federator.Workers.ReceiverWorker](ActivityPub.Federator.Workers.ReceiverWorker.md)
  - [ActivityPub.Federator.Workers.RemoteFetcherWorker](ActivityPub.Federator.Workers.RemoteFetcherWorker.md)
  - [ActivityPub.Fixtures](ActivityPub.Fixtures.md)
  - [ActivityPub.GenericCollectionStore](ActivityPub.GenericCollectionStore.md): The fallback backing store for ActivityPub collections that the lib itself owns, i.e. AP-native collections with no host-domain home, such as an actor's `keyPackages` (per the MLS-over-AP spec).
  - [ActivityPub.Instances](ActivityPub.Instances.md): Instances context.
  - [ActivityPub.Instances.Instance](ActivityPub.Instances.Instance.md): Instance.
  - [ActivityPub.JsonLd.Contexts](ActivityPub.JsonLd.Contexts.md): The JSON-LD contexts bundled in `priv/json_ld_contexts`, read and decoded once at compile time. Everything that needs a well-known context goes through here, so there is one list of them and no file is read at runtime: the loader for LD signatures, and the set of terms that hold objects (`ActivityPub.Federator.NestedObjects.Terms`).
  - [ActivityPub.JsonLd.IriTerms](ActivityPub.JsonLd.IriTerms.md): Which terms a JSON-LD `@context` defines as holding IRIs: the ones whose definition is a map with `"@type": "@id"`. A property with such a term holds an object or a reference to one (ActivityStreams Core §5.1), and a plain string value of it is an IRI.
  - [ActivityPub.MRF](ActivityPub.MRF.md): Message Rewrite Facility
  - [ActivityPub.MRF.KeywordMatcher](ActivityPub.MRF.KeywordMatcher.md): Matches a list of keywords against the visible text of some content: HTML tags are left out and entities decoded, case doesn't matter.
  - [ActivityPub.MRF.KeywordMatcher.Prepared](ActivityPub.MRF.KeywordMatcher.Prepared.md): Some content's visible text, ready for `ActivityPub.MRF.KeywordMatcher.match?/3`: each field's text (HTML left out, entities decoded) and its folded versions (look-alike characters folded). Built once by `ActivityPub.MRF.KeywordMatcher.prepare/2`, so content checked against several lists is read and folded once.

  - [ActivityPub.MRF.KeywordPolicy](ActivityPub.MRF.KeywordPolicy.md): Reject or Word-Replace messages with a keyword or regex
  - [ActivityPub.MRF.SimplePolicy](ActivityPub.MRF.SimplePolicy.md): Filter activities depending on their origin instance or other criteria.
  - [ActivityPub.Object](ActivityPub.Object.md)
  - [ActivityPub.Object.CollectionMember](ActivityPub.Object.CollectionMember.md): Membership row backing `ActivityPub.GenericCollectionStore`: one per member of a lib-owned collection (e.g. an actor's `keyPackages`).
  - [ActivityPub.Object.MergePatch](ActivityPub.Object.MergePatch.md): JSON Merge Patch ([RFC 7396](https://www.rfc-editor.org/rfc/rfc7396)) on decoded JSON: `create_merge_patch/2` gives what changed from one document to another, and `merge_patch/2` applies it.
  - [ActivityPub.Observer](ActivityPub.Observer.md): A seam for watching AP documents exactly as they arrive from remote instances, before any normalisation or verification.
  - [ActivityPub.Pruner](ActivityPub.Pruner.md): Prunes old remote data from the database. Our own (local) Tombstones and Deletes are kept, so an object of ours that was deleted still answers with its Tombstone.
  - [ActivityPub.Pruner.PruneDatabaseWorker](ActivityPub.Pruner.PruneDatabaseWorker.md): The worker to prune old data from the database.

  - [ActivityPub.Queries](ActivityPub.Queries.md): Contains queries for Object.

  - [ActivityPub.Queries.Fragments](ActivityPub.Queries.Fragments.md): Expressions on an `ap_object` row's `data`, one place each, for use inside a query: `import ActivityPub.Queries.Fragments`, with `Ecto.Query` imported. Apart from `ActivityPub.Queries`, as a macro cannot be used in the module that defines it.

  - [ActivityPub.RateLimit](ActivityPub.RateLimit.md): Rate limiter for ActivityPub using Hammer 7.x with ETS backend.
  - [ActivityPub.Safety](ActivityPub.Safety.md): How far a document is to be trusted, as the `authenticated` field of `ActivityPub.Object` says it: whether somebody vouched for it, and by what.
  - [ActivityPub.Safety.Containment](ActivityPub.Safety.Containment.md): This module contains some useful functions for containing objects to specific
origins and determining those origins.  They previously lived in the
ActivityPub `Transformer` module.
  - [ActivityPub.Safety.Encryption](ActivityPub.Safety.Encryption.md): Provides encryption and decryption functionality using RSA keys managed by ActivityPub.Safety.Keys.
  - [ActivityPub.Safety.HKDF](ActivityPub.Safety.HKDF.md): Provides a simple Hashed Message Authentication Code (HMAC)-based
key derivation function (HKDF).
  - [ActivityPub.Safety.HTTP.Signatures](ActivityPub.Safety.HTTP.Signatures.md): Implementation for behaviour from `HTTPSignatures` library.
  - [ActivityPub.Safety.IntegrityProofs](ActivityPub.Safety.IntegrityProofs.md): Verifies FEP-8b32 object integrity proofs: a signature that travels inside an activity or object, so it can be checked without asking the sender, and still holds when someone else passes the document on.
  - [ActivityPub.Safety.IntegrityProofs.Cryptosuites](ActivityPub.Safety.IntegrityProofs.Cryptosuites.md): The signature half of the JCS Data Integrity cryptosuites: given the 64 bytes `ActivityPub.Safety.IntegrityProofs.Proof.hash_data/2` produced, check a signature with a public key.
  - [ActivityPub.Safety.IntegrityProofs.Outgoing](ActivityPub.Safety.IntegrityProofs.Outgoing.md): Signs what we send (FEP-8b32), as the publisher hands it over, once each inbox's document is final: nothing may touch the body after this.
  - [ActivityPub.Safety.IntegrityProofs.Proof](ActivityPub.Safety.IntegrityProofs.Proof.md): What a Data Integrity proof signs: the bytes that `eddsa-jcs-2022` and `mldsa44-jcs-2024` both sign, and no more.
  - [ActivityPub.Safety.IntegrityProofs.Resolver](ActivityPub.Safety.IntegrityProofs.Resolver.md): Turns a proof's `verificationMethod` into a public key and the actor who controls it.
  - [ActivityPub.Safety.Keys](ActivityPub.Safety.Keys.md): Handles RSA keys for Actors & helpers for HTTP signatures

  - [ActivityPub.Safety.LinkedDataSignatures](ActivityPub.Safety.LinkedDataSignatures.md): Verify incoming Linked Data Signatures (RsaSignature2017) on ActivityPub activities.
  - [ActivityPub.Safety.LinkedDataSignatures.Canonicalizer](ActivityPub.Safety.LinkedDataSignatures.Canonicalizer.md): JSON-LD canonicalization (URDNA2015/RDFC-1.0) for Linked Data Signature verification.
  - [ActivityPub.Safety.LinkedDataSignatures.DocumentLoader](ActivityPub.Safety.LinkedDataSignatures.DocumentLoader.md): Custom JSON-LD document loader that serves bundled context files for common fediverse contexts, avoiding network requests during signature verification.
  - [ActivityPub.Safety.LinkedDataSignatures.HTTPClient](ActivityPub.Safety.LinkedDataSignatures.HTTPClient.md): HTTP client for `JSON.LD.DocumentLoader.RemoteDocument`, used to load `@context` URLs that aren't bundled. Those URLs are chosen by whoever sent the document being verified, so it applies the same checks as the federation HTTP client (`ActivityPub.Safety.ORF`) on every redirect hop, instead of json_ld's default client which has none.

  - [ActivityPub.Safety.Multibase](ActivityPub.Safety.Multibase.md): The multibase and multicodec encodings that FEP-8b32 and W3C Data Integrity use for keys and signatures.
  - [ActivityPub.Safety.ORF](ActivityPub.Safety.ORF.md): Outgoing Request Filter: the counterpart of `ActivityPub.MRF` for the requests the instance makes, rather than the messages it receives.
  - [ActivityPub.Test.Helpers](ActivityPub.Test.Helpers.md)
  - [ActivityPub.Test.HttpRequestMock](ActivityPub.Test.HttpRequestMock.md)
  - [ActivityPub.Test.IntegrityProofHelpers](ActivityPub.Test.IntegrityProofHelpers.md): Builds signed documents for tests, with throwaway keys, using the same hashing as verification (`ActivityPub.Safety.IntegrityProofs.Proof`).
  - [ActivityPub.Tests.ObanHelpers](ActivityPub.Tests.ObanHelpers.md): Oban test helpers.

  - [ActivityPub.Utils](ActivityPub.Utils.md): Misc functions used for federation

  - [ActivityPub.Web](ActivityPub.Web.md): The entrypoint for defining your web interface, such
as controllers, views, channels and so on.
  - [ActivityPub.Web.ActivityPubController](ActivityPub.Web.ActivityPubController.md): 
Endpoints for serving objects and collections, so the ActivityPub API can be used to read information from the server.
  - [ActivityPub.Web.ActorView](ActivityPub.Web.ActorView.md)
  - [ActivityPub.Web.C2SOutboxController](ActivityPub.Web.C2SOutboxController.md): Controller for ActivityPub Client-to-Server (C2S) API outbox endpoints.
  - [ActivityPub.Web.Collections](ActivityPub.Web.Collections.md): Shared AS2 `Collection`/`CollectionPage` envelope builders.
  - [ActivityPub.Web.Endpoint](ActivityPub.Web.Endpoint.md)
  - [ActivityPub.Web.ErrorHelpers](ActivityPub.Web.ErrorHelpers.md): Conveniences for translating and building error messages.

  - [ActivityPub.Web.ErrorView](ActivityPub.Web.ErrorView.md): Standard error view

  - [ActivityPub.Web.IncomingActivityPubController](ActivityPub.Web.IncomingActivityPubController.md): Endpoints for the ActivityPub inbox.
  - [ActivityPub.Web.LayoutView](ActivityPub.Web.LayoutView.md)
  - [ActivityPub.Web.ObjectView](ActivityPub.Web.ObjectView.md)
  - [ActivityPub.Web.Plugs.AcceptsPlug](ActivityPub.Web.Plugs.AcceptsPlug.md): Picks the format for routes that serve both ActivityPub JSON and HTML, as `Phoenix.Controller.accepts/2` does, except that a request listing a JSON type first gets JSON even when it also accepts `*/*`.
  - [ActivityPub.Web.Plugs.DigestPlug](ActivityPub.Web.Plugs.DigestPlug.md)
  - [ActivityPub.Web.Plugs.EnsureHTTPSignaturePlug](ActivityPub.Web.Plugs.EnsureHTTPSignaturePlug.md): Ensures HTTP signature has been validated by previous plugs on ActivityPub requests.

  - [ActivityPub.Web.Plugs.FetchHTTPSignaturePlug](ActivityPub.Web.Plugs.FetchHTTPSignaturePlug.md)
  - [ActivityPub.Web.Plugs.HTTPSignaturePlug](ActivityPub.Web.Plugs.HTTPSignaturePlug.md)
  - [ActivityPub.Web.Plugs.MappedSignatureToIdentityPlug](ActivityPub.Web.Plugs.MappedSignatureToIdentityPlug.md)
  - [ActivityPub.Web.ProxyRemoteObjectController](ActivityPub.Web.ProxyRemoteObjectController.md)
  - [ActivityPub.Web.RedirectController](ActivityPub.Web.RedirectController.md)
  - [ActivityPub.Web.Router](ActivityPub.Web.Router.md)
  - [ActivityPub.Web.Telemetry](ActivityPub.Web.Telemetry.md)
  - [ActivityPub.Web.UserSocket](ActivityPub.Web.UserSocket.md)
  - [ActivityPub.Web.WebFingerController](ActivityPub.Web.WebFingerController.md)

- Icons
  - [Iconify](Iconify.md): 
Phoenix helpers for using 100,000+ SVG icons from 100+ icon sets compiled by [Iconify](https://icon-sets.iconify.design) (visit that site to browse the sets available and preview the icons)
  - [Iconify.Icon](Iconify.Icon.md): A `Surface` component for rendering icons using various methods.
  - [Iconify.MaterialSymbols.CalendarMonth](Iconify.MaterialSymbols.CalendarMonth.md)

- Utilities
  - [AbsintheClient](AbsintheClient.md): Supports use of GraphQL documents from with app containing the Absinthe schema
  - [AbsintheClient.Helpers](AbsintheClient.Helpers.md)
  - [ConsoleHelpers](ConsoleHelpers.md): Handy aliases and imports to add to your iex CLI session
  - [DaisyTheme](DaisyTheme.md): Validates and emits the tokens supported by Bonfire custom themes.
  - [DummyAdapter](DummyAdapter.md)
  - [Emote](Emote.md): 
Small lib for converting emoticons and emoji names to emoji characters
  - [Entrepot](Entrepot.md): 
Minimal, composable file upload, storage, and streamed data migrations for Elixir apps, flexibly and with minimal dependencies.
  - [Entrepot.Ecto](Entrepot.Ecto.md): 
Ecto integration for [Entrepôt](https://github.com/bonfire-networks/entrepot)
  - [Entrepot.Ecto.Type](Entrepot.Ecto.Type.md)
  - [Entrepot.Errors.InvalidLocator](Entrepot.Errors.InvalidLocator.md)
  - [Entrepot.Errors.InvalidStorage](Entrepot.Errors.InvalidStorage.md)
  - [Entrepot.Fetcher](Entrepot.Fetcher.md): Fetches the body of a `URI` for the `Entrepot.Upload` implementation of `URI`.
  - [Entrepot.Fetchers.Httpc](Entrepot.Fetchers.Httpc.md): The default `Entrepot.Fetcher`. It fetches the URI with `:httpc`, which does not restrict the target host, the redirects or the size of the body. It gives up after 15 seconds.
  - [Entrepot.LocalFile](Entrepot.LocalFile.md): A file on the local disk that a `Entrepot.Transform` reads, and may replace with a new one. It is an optional building block: nothing here runs unless you call it.
  - [Entrepot.Locator](Entrepot.Locator.md): A struct representing a stored file's location and metadata.
  - [Entrepot.Rechunk](Entrepot.Rechunk.md): Re-chunks a stream of binaries into chunks of at least `size` bytes (the last one may be shorter).
  - [Entrepot.Runner](Entrepot.Runner.md): Runs a command for `Entrepot.Transform`, and gives what it printed.
  - [Entrepot.Runners.SystemCmd](Entrepot.Runners.SystemCmd.md): The default `Entrepot.Runner`. It runs the command with `System.cmd/3`, with standard error merged into standard output.
  - [Entrepot.Storage](Entrepot.Storage.md): A behaviour module defining the interface for storage backends.
  - [Entrepot.Storages.Disk](Entrepot.Storages.Disk.md)
  - [Entrepot.Storages.RAM](Entrepot.Storages.RAM.md)
  - [Entrepot.Storages.S3](Entrepot.Storages.S3.md)
  - [Entrepot.Transform](Entrepot.Transform.md): Runs one transform on a `Entrepot.LocalFile`, and gives the file it made.
  - [Entrepot.Upload](Entrepot.Upload.md): A protocol defining the interface for file uploads.
  - [Entrepot.Uploader](Entrepot.Uploader.md): A behaviour module for implementing custom uploaders.
  - [Entrepot.Versions](Entrepot.Versions.md): Makes versions of a file, such as a thumbnail or a poster frame. Each version is the result of one `Entrepot.Transform`.
  - [Forecastr](Forecastr.md): Forecastr is an application that queries the Open Weather Map API
  - [Forecastr.Cache](Forecastr.Cache.md): "Proxy" module for different caches

  - [Forecastr.Renderer.ANSI](Forecastr.Renderer.ANSI.md): ANSI renderer
  - [Forecastr.Renderer.ASCII](Forecastr.Renderer.ASCII.md): ASCII renderer
Render weather ASCII art

  - [Forecastr.Renderer.Colours](Forecastr.Renderer.Colours.md): Return the right colour sequence given an output_type such as (:ascii, :ansi, :png)

  - [Forecastr.Renderer.Giphy](Forecastr.Renderer.Giphy.md): Giphy renderer

  - [Forecastr.Renderer.HTML](Forecastr.Renderer.HTML.md): HTML renderer
  - [Forecastr.Renderer.JSON](Forecastr.Renderer.JSON.md): JSON "renderer".

  - [Forecastr.Renderer.PNG](Forecastr.Renderer.PNG.md): PNG renderer
Render from a list of text to PNG
  - [Import2Alias](Import2Alias.md)
  - [Import2Alias.CallerTracer](Import2Alias.CallerTracer.md)
  - [Import2Alias.Server](Import2Alias.Server.md)
  - [Paginator](Paginator.md): Defines a paginator.
  - [Paginator.Page](Paginator.Page.md): Defines a page.
  - [Paginator.PageInfo](Paginator.PageInfo.md): Defines page page_info.
  - [PaperTrail](PaperTrail.md)
  - [PaperTrail.ConfiguredType](PaperTrail.ConfiguredType.md): An `Ecto.ParameterizedType` that delegates to the type configured against the `:paper_trail` app, resolved at runtime. For example, with
  - [PaperTrail.Multi](PaperTrail.Multi.md)
  - [PaperTrail.RepoClient](PaperTrail.RepoClient.md)
  - [PaperTrail.Serializer](PaperTrail.Serializer.md): Serialization functions to create a version struct

  - [PaperTrail.Version](PaperTrail.Version.md)
  - [PaperTrail.VersionQueries](PaperTrail.VersionQueries.md)
  - [UserAuthLiveMount](UserAuthLiveMount.md)

## Mix Tasks

- Utilities
  - [mix bonfire.account.new](Mix.Tasks.Bonfire.Account.New.md): Creates an account in the database, automatically activated
  - [mix bonfire.docs](Mix.Tasks.Bonfire.Docs.md): Runs `mix docs` with the beam directories listed in the project's `docs: [source_beam: ...]`, so every listed extension gets its module pages. See `Mix.Tasks.Bonfire.FullDocs.run_docs/2`.
  - [mix bonfire.extension.compile](Mix.Tasks.Bonfire.Extension.Compile.md): (re)compiles dependencies.
  - [mix bonfire.extension.copy_migrations](Mix.Tasks.Bonfire.Extension.CopyMigrations.md)
  - [mix bonfire.extension.installer](Mix.Tasks.Bonfire.Extension.Installer.md)
  - [mix bonfire.full_docs](Mix.Tasks.Bonfire.FullDocs.md): Generates docs for your app and *all* of its deps
  - [mix bonfire.gen.component](Mix.Tasks.Bonfire.Gen.Component.md): `just mix bonfire.gen.component stateless Bonfire.MyUIExtension MyComponent`
or
`just mix bonfire.gen.component stateful Bonfire.MyUIExtension MyComponent`
  - [mix bonfire.gen.extension](Mix.Tasks.Bonfire.Gen.Extension.md): `just mix bonfire.gen.extension Bonfire.MyExtension`
  - [mix bonfire.gen.extension.ui](Mix.Tasks.Bonfire.Gen.Extension.Ui.md): `just mix bonfire.gen.extension.ui Bonfire.MyExtension`
  - [mix bonfire.gen.routes_module](Mix.Tasks.Bonfire.Gen.RoutesModule.md): `just mix bonfire.gen.routes_module Bonfire.MyUIExtension`
  - [mix bonfire.gen.ui](Mix.Tasks.Bonfire.Gen.Ui.md): `just mix bonfire.gen.ui Bonfire.MyExtension`
  - [mix bonfire.gen.view](Mix.Tasks.Bonfire.Gen.View.md): `just mix bonfire.gen.view Bonfire.MyUIExtension MyView`
  - [mix bonfire.gen.widget](Mix.Tasks.Bonfire.Gen.Widget.md): `just mix bonfire.gen.widget Bonfire.MyUIExtension MyWidget`
  - [mix bonfire.gen_tailwind_sources](Mix.Tasks.Bonfire.GenTailwindSources.md): Regenerates `assets/css/_tailwind_sources.css`. See `Bonfire.UI.Common.TailwindSources`.
  - [mix bonfire.ghost.repair_topic_boost_dates](Mix.Tasks.Bonfire.Ghost.RepairTopicBoostDates.md): Previews, applies, or rolls back a filtered Ghost topic-boost date repair.
  - [mix bonfire.ghost.repair_topic_routing](Mix.Tasks.Bonfire.Ghost.RepairTopicRouting.md): Previews, applies, or rolls back a routing-only repair for imported Ghost articles.
  - [mix bonfire.install.copy_configs](Mix.Tasks.Bonfire.Install.CopyConfigs.md)
  - [mix bonfire.install.copy_migrations](Mix.Tasks.Bonfire.Install.CopyMigrations.md)
  - [mix bonfire.install.extension](Mix.Tasks.Bonfire.Install.Extension.md)
  - [mix bonfire.localise.extract](Mix.Tasks.Bonfire.Localise.Extract.md): Extracts the `l()` strings of the app's own `lib/` and of every Mix dep that uses a `path` (the extensions and forks in `config/deps.path`), and writes each domain's template back where it is kept
  - [mix bonfire.localise.merge_annotations](Mix.Tasks.Bonfire.Localise.MergeAnnotations.md): Merges the annotated copies of each source (`.pot`, or `.po`) from several directories into one directory
  - [mix bonfire.localise.tx_config](Mix.Tasks.Bonfire.Localise.TxConfig.md): Points each resource in the committed `.tx/config` whose domain a path dep keeps (the extensions and forks in `config/deps.path`) at that dep
  - [mix bonfire.localise.untranslated](Mix.Tasks.Bonfire.Localise.Untranslated.md): Scans the per-locale gettext catalogs and reports every message that is
*correctly wrapped* for localisation (so it exists in a `.po` catalog) but
has an empty translation for a given locale.
  - [mix bonfire.localise_coverage](Mix.Tasks.Bonfire.LocaliseCoverage.md): Counts, per locale and domain, how many of the source strings a locale translates, and writes the counts to `<dir>/coverage.json`, for the language picker to turn into a share.
  - [mix bonfire.release](Mix.Tasks.Bonfire.Release.md)
  - [mix bonfire.secrets](Mix.Tasks.Bonfire.Secrets.md): Generates secrets and prints to the terminal.
    mix bonfire.secrets [length]
By default, it generates keys 64 characters long.
The minimum value for `length` is 32.

  - [mix bonfire.settings.gaps](Mix.Tasks.Bonfire.Settings.Gaps.md): Builds `Bonfire.Common.ConfigSettingsRegistry` from the compiled code and reports
  - [mix bonfire.settings.locate](Mix.Tasks.Bonfire.Settings.Locate.md): Prints where a key is declared (with its declaration) and every place it is read, from `Bonfire.Common.ConfigSettingsRegistry`. The key is given as Elixir terms, and is normalised as reads resolve it (`Bonfire.Common.Config.keys_tree/1`), so `[:ui, :theme, :accent]` finds `[:bonfire, :ui, :theme, :accent]`.
  - [mix bonfire.user.admin.promote](Mix.Tasks.Bonfire.User.Admin.Promote.md): Promotes a user to an administrator
  - [mix bonfire.user.new](Mix.Tasks.Bonfire.User.New.md): Creates an user in the database (and an account, automatically activated)
  - [mix iconify.weight_variants](Mix.Tasks.Iconify.WeightVariants.md): Generates the scoped weight-variant stylesheets for every icon already present in
`icons.css`, according to the `config :iconify_ex, :weight_variants` map
(e.g. `%{"ph" => ["thin", "duotone"]}` produces `icons-thin.css` and `icons-duotone.css`).
  - [mix import2alias](Mix.Tasks.Import2alias.md)
  - [mix papertrail.install](Mix.Tasks.Papertrail.Install.md)

