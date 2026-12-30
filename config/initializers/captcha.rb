Rails.application.config.captcha_hmac_secret = Rails.application.key_generator.generate_key('captcha')
