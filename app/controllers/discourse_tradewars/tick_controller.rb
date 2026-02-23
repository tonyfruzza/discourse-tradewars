# frozen_string_literal: true

module ::DiscourseTradewars
  class TickController < ::ApplicationController
    requires_plugin PLUGIN_NAME
    skip_before_action :check_xhr
    skip_before_action :verify_authenticity_token

    def complete
      # Validate internal API key
      api_key = request.headers["X-Discourse-Api-Key"]
      unless api_key.present? && ApiKey.active.where(key: api_key).exists?
        return render json: { error: "Invalid API key" }, status: 403
      end

      unless SiteSetting.tradewars_digest_enabled
        return render json: { status: "digest disabled" }, status: 200
      end

      digest_data = JSON.parse(request.body.read) rescue {}
      opted_in_users = digest_data["opted_in_users"] || []
      top_players = digest_data["top_players"] || []
      turns_per_day = digest_data["turns_per_day"] || 300

      Jobs.enqueue(
        :tradewars_send_digest,
        opted_in_users: opted_in_users,
        top_players: top_players,
        turns_per_day: turns_per_day,
      )

      render json: { status: "digest enqueued", users: opted_in_users.size }
    end
  end
end
