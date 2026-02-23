# frozen_string_literal: true

require "jwt"

module ::DiscourseTradewars
  class JwtClient
    def self.token_for(user)
      payload = {
        discourse_user_id: user.id,
        username: user.username,
        admin: user.admin?,
        iat: Time.now.to_i,
        exp: 5.minutes.from_now.to_i,
      }

      JWT.encode(payload, SiteSetting.tradewars_jwt_secret, "HS256")
    end
  end
end
