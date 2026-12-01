import Config

# Web push
config :bonfire_notify, Bonfire.Notify.WebPush, adapter: Bonfire.Notify.WebPush.HttpAdapter

# the app card at the bottom of every page offers turning on push, as one of its rows
config :bonfire_ui_common, Bonfire.UI.Common.AppBannerLive,
  rows: [push: Bonfire.Notify.AppBannerPushRowLive]
