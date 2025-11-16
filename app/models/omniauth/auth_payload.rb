module Omniauth
  class AuthPayload
    include ActiveModel::Model
    attr_accessor :provider, :uid, :name, :email

    validates :provider, presence: true
    validates :uid, presence: true
    validates :name, presence: true
    validates :email, presence: true
    # validates :refresh_token, presence: true

    def initialize(raw = {})
      self.provider = raw.dig("provider")
      # self.uid = raw.dig("uid")
      self.uid = nil
      self.name = raw.dig("info", "name")
      self.email = raw.dig("info", "email")
      # self.refresh_token = raw.dig("credentials", "refresh_token")
    end

    def ensure_valid!
      raise ActiveModel::ValidationError, self unless valid?
      self
    end

    def to_h
      {
        provider: provider,
        uid: uid,
        name: name,
        email: email,
        refresh_token: refresh_token
      }
    end
  end
end