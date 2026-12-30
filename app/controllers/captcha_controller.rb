class CaptchaController < ApplicationController
  def create
    options = Altcha::V2::CreateChallengeOptions.new(
      algorithm: 'PBKDF2/SHA-256',
      cost: 5000,
      counter: SecureRandom.random_number(5000..10000),
      hmac_signature_secret: Rails.application.config.captcha_hmac_secret,
      expires_at: 20.minutes.from_now,
    )

    render json: Altcha::V2.create_challenge(options)
  end
end
