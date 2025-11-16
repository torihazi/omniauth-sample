class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  rescue_from ActiveModel::ValidationError, with: :render_validation_error

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def render_validation_error(exception)
    Rails.logger.error "Validation error: from #{exception.model.class.name}: #{exception.model.errors.full_messages.join(", ")}"

    respond_to do |format|
      format.html { redirect_to root_path, alert: "認証に失敗しました。お手数ですが、再度認証を行ってください。" }
      format.json { render json: { error: "認証に失敗しました。" }, status: :unprocessable_entity }
    end
  end
end
