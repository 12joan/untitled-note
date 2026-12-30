module Captchaable
  CaptchaResult = Struct.new(:ok?, :message)

  def verify_captcha
    encoded_payload = params.require(:altcha)

    return CaptchaResult.new(true, nil) if Rails.env.test? && encoded_payload == 'test'

    payload = Altcha::V2::Payload.from_json(Base64.decode64(encoded_payload))

    result = Altcha::V2.verify_solution(
      payload.challenge,
      payload.solution,
      hmac_signature_secret: Rails.application.config.captcha_hmac_secret,
    )

    logger.info result.inspect

    return CaptchaResult.new(true, nil) if result.verified
    return CaptchaResult.new(false, 'CAPTCHA expired') if result.expired
    return CaptchaResult.new(false, 'Something went wrong with the CAPTCHA')
  end
end
