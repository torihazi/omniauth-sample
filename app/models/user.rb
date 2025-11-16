class User < ApplicationRecord
  validates :provider, presence: true
  validates :uid, presence: true
  validates :name, presence: true
  validates :email, presence: true
  validates :refresh_token, presence: true

  def self.from_omniauth!(auth_hash)
    user = User.find_or_initialize_by(provider: auth_hash[:provider], uid: auth_hash[:uid]) do |user|
      user.name = auth_hash[:name]
      user.email = auth_hash[:email]
      user.refresh_token = auth_hash[:refresh_token]
    end
    user.save!
    user
  end
end