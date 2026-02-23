# frozen_string_literal: true

DiscourseTradewars::Engine.routes.draw do
  # API proxy routes — forwarded to game service
  get "/api/*path" => "game#proxy"
  post "/api/*path" => "game#proxy"
  put "/api/*path" => "game#proxy"
  delete "/api/*path" => "game#proxy"

  # Public stats routes (no auth required)
  get "/stats/rankings" => "stats#rankings"
  get "/stats/universe" => "stats#stats"

  # Internal tick callback (called by game service after daily tick)
  post "/internal/tick-complete" => "tick#complete"
end

Discourse::Application.routes.draw do
  mount ::DiscourseTradewars::Engine, at: "/tw"

  # Catch-all for Ember routes — must come after engine mount
  get "/tw" => "discourse_tradewars/game#respond"
  get "/tw/*path" => "discourse_tradewars/game#respond"
end
