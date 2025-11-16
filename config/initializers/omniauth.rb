Rails.application.config.middleware.use OmniAuth::Builder do
  provider :github,
    Rails.application.config.github_client_id,
    Rails.application.config.github_client_secret
  provider :google_oauth2,
    Rails.application.config.google_client_id,
    Rails.application.config.google_client_secret,
    {
      prompt: "select_account"
    }
end