# frozen_string_literal: true

module Jobs
  class TradewarsSendDigest < ::Jobs::Base
    def execute(args)
      return unless SiteSetting.tradewars_enabled
      return unless SiteSetting.tradewars_digest_enabled

      opted_in_users = args[:opted_in_users] || []
      top_players = args[:top_players] || []
      turns_per_day = args[:turns_per_day] || 300

      opted_in_users.each do |player_data|
        discourse_user_id = player_data["discourse_user_id"]
        username = player_data["username"]

        user = User.find_by(id: discourse_user_id)
        next unless user
        next if user.staged?

        # Build digest email
        subject = "[TradeWars] Daily Report — #{Date.today.strftime('%B %d, %Y')}"

        leaderboard_text = top_players.first(5).map.with_index do |p, i|
          "  #{i + 1}. #{p['username']} — #{p['credits']} credits"
        end.join("\n")

        body = <<~HTML
          <h2>TradeWars Daily Report</h2>
          <p>Commander #{username}, your turns have been refreshed!</p>
          <ul>
            <li>Turns available: <strong>#{turns_per_day}</strong></li>
          </ul>

          <h3>Top Traders</h3>
          <pre>#{leaderboard_text}</pre>

          <p>
            <a href="#{Discourse.base_url}/tw">Launch TradeWars</a>
          </p>

          <p style="color: #666; font-size: 12px;">
            To stop receiving these emails, disable the digest option in your TradeWars profile.
          </p>
        HTML

        begin
          Email::Sender.new(
            UserNotifications.build_email(
              user.email,
              template: "user_notifications.tradewars_digest",
              subject: subject,
              body: body,
            ),
            :tradewars_digest,
            user,
          ).send
        rescue => e
          Rails.logger.error("TradeWars digest email failed for #{username}: #{e.message}")
        end
      end
    end
  end
end
