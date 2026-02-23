# frozen_string_literal: true

# name: discourse-tradewars
# about: TradeWars-inspired door game for Discourse
# version: 0.1.0
# authors: aktar
# url: https://github.com/aktar/discourse-tradewars
# required_version: 2.7.0

enabled_site_setting :tradewars_enabled

register_asset "stylesheets/tradewars.scss"

module ::DiscourseTradewars
  PLUGIN_NAME = "discourse-tradewars"
end

require_relative "lib/discourse_tradewars/engine"

after_initialize do
  # Engine handles controller autoloading
end
