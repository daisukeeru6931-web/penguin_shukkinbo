require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module PenguinShukkinbo
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # 日付と時刻は日本時間、文は日本語にする
    config.time_zone = "Tokyo"
    config.i18n.default_locale = :ja

    # 写真を縮める道具は、ImageMagickを使う
    config.active_storage.variant_processor = :mini_magick
  end
end
