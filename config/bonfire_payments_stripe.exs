import Config

#### Extension-specific compile-time configuration goes here, everything else should be in `Bonfire.PaymentsStripe.RuntimeConfig`

# Tests talk to PaperTiger, a Stripe server that runs inside the BEAM, never to Stripe. Its address is that of the port it picks at start, so the tests set `:api_base_url` (see `Bonfire.Payments.Stripe.PaperTigerHelpers`)
if config_env() == :test do
  config :stripity_stripe,
    api_key: "sk_test_paper_tiger",
    http_module: PaperTiger.StripityStripeHackney

  config :bonfire_payments_stripe,
    webhook_secret: "whsec_paper_tiger_test",
    connect_webhook_secret: "whsec_paper_tiger_connect_test"
end

# renewals and failed charges in tests: PaperTiger's billing engine, driven by hand once the test has moved the clock
if config_env() == :test do
  config :paper_tiger, :billing_engine, true
end
