# frozen_string_literal: true

class Users::ConfirmationsController < Devise::ConfirmationsController
  include Captchaable
  prepend_before_action :check_captcha, only: [:create]

  layout 'auth_form'

  # GET /resource/confirmation/new
  # def new
  #   super
  # end

  # POST /resource/confirmation
  # def create
  #   super
  # end

  # GET /resource/confirmation?confirmation_token=abcdef
  # def show
  #   super
  # end

  protected

  def check_captcha
    result = verify_captcha
    return if result.ok?

    self.resource = resource_class.new
    resource.errors.add(:base, result.message)

    respond_with_navigational(resource) do
      render :new
    end
  end

  # The path used after resending confirmation instructions.
  # def after_resending_confirmation_instructions_path_for(resource_name)
  #   super(resource_name)
  # end

  # The path used after confirmation.
  # def after_confirmation_path_for(resource_name, resource)
  #   super(resource_name, resource)
  # end
end
