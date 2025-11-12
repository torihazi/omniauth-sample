Rails.application.config.middleware.use OmniAuth::Builder do
  provier :github, ENV['GITHUB_CLIENT_ID'], ENV['GITHUB_CLIENT_SECRET'],
end