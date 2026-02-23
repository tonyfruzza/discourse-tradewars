# frozen_string_literal: true

module ::DiscourseTradewars
  class GameController < ::ApplicationController
    requires_plugin PLUGIN_NAME

    def respond
      render plain: ""
    end

    def proxy
      ensure_logged_in

      token = JwtClient.token_for(current_user)
      service_url = SiteSetting.tradewars_game_service_url
      path = params[:path]
      upstream_url = "#{service_url}/api/#{path}"

      uri = URI.parse(upstream_url)

      http = Net::HTTP.new(uri.host, uri.port)
      http.open_timeout = 5
      http.read_timeout = 10

      upstream_request =
        case request.method
        when "GET"
          Net::HTTP::Get.new(uri.request_uri)
        when "POST"
          req = Net::HTTP::Post.new(uri.request_uri)
          req.body = request.body.read
          req.content_type = "application/json"
          req
        when "PUT"
          req = Net::HTTP::Put.new(uri.request_uri)
          req.body = request.body.read
          req.content_type = "application/json"
          req
        when "DELETE"
          Net::HTTP::Delete.new(uri.request_uri)
        else
          return render json: { error: "Method not allowed" }, status: 405
        end

      upstream_request["Authorization"] = "Bearer #{token}"

      response = http.request(upstream_request)
      render json: response.body, status: response.code.to_i
    rescue Errno::ECONNREFUSED, Net::OpenTimeout, Net::ReadTimeout => e
      render json: { error: "Game service unavailable: #{e.message}" }, status: 502
    end
  end
end
