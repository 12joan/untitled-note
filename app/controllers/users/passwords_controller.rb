# frozen_string_literal: true

class Users::PasswordsController < Devise::PasswordsController
  include Captchaable
  prepend_before_action :check_captcha, only: [:create]

  layout 'auth_form'

  # GET /resource/password/new
  # def new
  #   super
  # end

  # POST /resource/password
  # def create
  #   super
  # end

  # GET /resource/password/edit?reset_password_token=abcdef
  # def edit
  #   super
  # end

  # PUT /resource/password
  # def update
  #   super
  # end

  protected

  def check_captcha
    result = verify_captcha
    return if result.ok?

    self.resource = resource_class.new

    resource.errors.add(:base, result.message)

    set_minimum_password_length

    respond_with_navigational(resource) do
      render :new
    end
  end

  # def after_resetting_password_path_for(resource)
  #   super(resource)
  # end

  # The path used after sending reset password instructions
  # def after_sending_reset_password_instructions_path_for(resource_name)
  #   super(resource_name)
  # end
end
