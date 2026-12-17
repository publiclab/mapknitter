# Be sure to restart your server when you modify this file.

# Your secret key for verifying the integrity of signed cookies.
# If you change this key, all old signed cookies will become invalid!
# Make sure the secret is at least 30 characters and all random,
# no regular words or you'll be exposed to dictionary attacks.

# Production reads the key from the environment and will not boot without it.
# Development and test keep the local keys in config/secrets.yml.
if Rails.env.production?
  secret_key_base = ENV.fetch("SECRET_KEY_BASE", "").strip
  if secret_key_base.empty?
    raise "SECRET_KEY_BASE must be set to a unique secret when RAILS_ENV is production"
  end

  Mapknitter::Application.config.secret_key_base = secret_key_base
end
