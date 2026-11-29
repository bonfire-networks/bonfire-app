# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html)

## [Unreleased]

- ✨ Admins of instances with the community flavour can import a WordPress site, from an export file or through its REST API. The site can tell Bonfire when it publishes, to keep the two in sync, and posts removed on WordPress are hidden here, checked daily by default. Admins choose whether to keep the imported HTML's structure or strip it down (thanks @mayel)
- ✨ Paid memberships, with Stripe, in the coordination flavour. An admin makes an instance circle named `membership:<name>` and sets a price. People subscribe on the **Memberships** page and manage billing in Stripe's portal. They join the circle once Stripe confirms the payment, and leave it when the subscription ends. Admins set `STRIPE_SECRET_KEY` and `STRIPE_WEBHOOK_SECRET` and point a Stripe webhook at `/payments/webhook/stripe`. People's own Stripe accounts can be connected too, and their keys are encrypted with `ENCRYPTION_KEY`, or `SECRET_KEY_BASE` when that is not set, so admins must copy `SECRET_KEY_BASE` into `ENCRYPTION_KEY` before they ever change it (thanks @mayel)
- ✨ Admins choose the map style (Liberty, Bright, Positron, Dark, Fiord, or the address of a style of their own), and each member can choose their own. Places named "Online", "Zoom" and the like are no longer sent to the geocoder. The new `MAPS_BACKEND` setting (`openfreemap` by default, `mapbox` or `none`) and `MAP_STYLES_URL` replace the Mapbox key that was set in the env template, so instances using Mapbox now need `MAPS_BACKEND=mapbox` and their own `MAPBOX_API_KEY` (thanks @mayel)
- ✨ Two new feed filters, **Happening** and **Nearby**, and a sort by start date (thanks @mayel):
  - Happening: today, tomorrow, this weekend, this week, next week, this month, next month, or a date range of your choice, in your time zone
  - Nearby: within a distance of a place, or inside the area shown on a map
  - In the filters menu, rows can be collapsed, **Time range** is now called **Posted**, and there is a **Content types** row

- ✨ A new page to browse events, with (thanks @mayel):
  - a search box on the upcoming list, and a map view
  - **My events**, upcoming and past: those of people you follow, and your own
  - events starting near you, within a radius of 50 km or miles that each member can change
  - categories shown as topic chips with icons, each with its own colour, also on cards, map markers and the placeholder of an event with no image. Admins set the list, names, icons and nesting with `categories` in the gatherings config, which replaces `categories_nesting` and `categories_as_labels`
  - an event's online link and participation link shown beside its place
  - a remote event's description shown as its text, and its summary only when it has none, since Gancio, Mobilizon and WordPress write a "when and where" summary for Mastodon
  - After upgrading, admins should re-index existing events so that they appear in search, with `Bonfire.Search.reindex_all` or `Bonfire.Search.Indexer.reindex_from_db(only: [Bonfire.Gatherings.Reindex])` in the Elixir (iex) console. A daily job removes events that ended more than 30 days ago from the index. Two new geolocation indexes are built when the app starts, which can take a while on a large instance