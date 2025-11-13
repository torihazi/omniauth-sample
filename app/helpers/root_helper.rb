module RootHelper
  def current_provider_info
    provider_key = session[:user]&.keys&.first
    session[:user]&.dig(provider_key, "info")
  end
end