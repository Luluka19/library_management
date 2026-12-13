require_relative "boot"
require "rails/all"
Bundler.require(*Rails.groups)

module LibraryManagement
  class Application < Rails::Application
    config.load_defaults 7.1
    config.time_zone = "Europe/Moscow"
    config.i18n.default_locale = :ru
    config.generators.system_tests = nil
    config.autoload_lib(ignore: %w[assets tasks])
  end
end
