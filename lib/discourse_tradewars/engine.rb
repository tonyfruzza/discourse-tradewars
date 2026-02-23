# frozen_string_literal: true

module ::DiscourseTradewars
  class Engine < ::Rails::Engine
    engine_name DiscourseTradewars::PLUGIN_NAME
    isolate_namespace DiscourseTradewars
  end
end
