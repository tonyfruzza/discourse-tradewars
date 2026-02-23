# frozen_string_literal: true

module ::DiscourseTradewars
  class StatsController < ::ApplicationController
    requires_plugin PLUGIN_NAME
    skip_before_action :check_xhr
    skip_before_action :ensure_logged_in
    skip_before_action :redirect_to_login_if_required

    def rankings
      service_url = SiteSetting.tradewars_game_service_url
      uri = URI.parse("#{service_url}/api/rankings")

      http = Net::HTTP.new(uri.host, uri.port)
      http.open_timeout = 5
      http.read_timeout = 10

      response = http.request(Net::HTTP::Get.new(uri.request_uri))
      render json: response.body, status: response.code.to_i
    rescue Errno::ECONNREFUSED, Net::OpenTimeout, Net::ReadTimeout => e
      render json: { error: "Game service unavailable: #{e.message}" }, status: 502
    end

    def stats
      service_url = SiteSetting.tradewars_game_service_url
      uri = URI.parse("#{service_url}/api/stats")

      http = Net::HTTP.new(uri.host, uri.port)
      http.open_timeout = 5
      http.read_timeout = 10

      response = http.request(Net::HTTP::Get.new(uri.request_uri))
      render json: response.body, status: response.code.to_i
    rescue Errno::ECONNREFUSED, Net::OpenTimeout, Net::ReadTimeout => e
      render json: { error: "Game service unavailable: #{e.message}" }, status: 502
    end
  end
end
