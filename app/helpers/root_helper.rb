module RootHelper
  def current_provider_info
    provider_key = session[:user]&.keys&.first
    session[:user]&.dig(provider_key, "info")
  end

  def has_token?
    provider_key = session[:user]&.keys&.first
    session[:user]&.dig(provider_key, "token").present?
  end

  def has_refresh_token?
    provider_key = session[:user]&.keys&.first
    session[:user]&.dig(provider_key, "refresh_token").present?
  end
end