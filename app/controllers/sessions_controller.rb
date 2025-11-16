class SessionsController < ApplicationController
    def create
        auth_hash = request.env['omniauth.auth']
        auth_payload = Omniauth::AuthPayload.new(auth_hash).ensure_valid!
        user = User.from_omniauth!(auth_payload.to_h)
        session[:user_id] = user.id
        redirect_to root_path, notice: 'ログインしました'
    end

    def destroy
        session[:user_id] = nil
        redirect_to root_path, notice: 'ログアウトしました'
    end
end
