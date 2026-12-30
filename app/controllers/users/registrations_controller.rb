# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  include Captchaable
  prepend_before_action :check_captcha, only: [:create]

  layout 'auth_form'

  # before_action :configure_sign_up_params, only: [:create]
  # before_action :configure_account_update_params, only: [:update]

  def create
    if sign_up_enabled?
      super

      if resource.persisted?
        resource.projects.create!(name: 'My project')
      end
    else
      raise 'Sign up disabled'
    end
  end

  # GET /resource/sign_up
  def new
    if sign_up_enabled?
      super
    else
      redirect_to '/', notice: 'The administrator for this instance has disabled account creation./Sign up disabled'
    end
  end

  # GET /resource/edit
  # def edit
  #   super
  # end

  # PUT /resource
  # def update
  #   super
  # end

  # DELETE /resource
  # def destroy
  #   super
  # end

  # GET /resource/cancel
  # Forces the session data which is usually expired after sign
  # in to be expired now. This is useful if the user wants to
  # cancel oauth signing in/up in the middle of the process,
  # removing all OAuth session data.
  # def cancel
  #   super
  # end

  protected

  def sign_up_enabled?
    Rails.application.config.sign_up_enabled
  end

  def check_captcha
    result = verify_captcha
    return if result.ok?

    self.resource = resource_class.new sign_up_params

    resource.validate
    resource.errors.add(:base, result.message)

    set_minimum_password_length

    respond_with_navigational(resource) do
      render :new
    end
  end

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_up_params
  #   devise_parameter_sanitizer.permit(:sign_up, keys: [:attribute])
  # end

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_account_update_params
  #   devise_parameter_sanitizer.permit(:account_update, keys: [:attribute])
  # end

  # The path used after sign up.
  # def after_sign_up_path_for(resource)
  #   super(resource)
  # end

  # The path used after sign up for inactive accounts.
  # def after_inactive_sign_up_path_for(resource)
  #   super(resource)
  # end
end
