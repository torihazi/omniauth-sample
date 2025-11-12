class SessionsController < ApplicationController
    def create
        auth_hash = request.env['omniauth.auth']

        Rails.logger.info "auth_hash: #{auth_hash.inspect}"

        session[:user] = {
            provider: auth_hash['provider'],
            uid: auth_hash['uid'],
            info: auth_hash['info']
        }

        redirect_to root_path, notice: 'ログインしました'
    end

    def destroy
        session[:user] = nil
        redirect_to root_path, notice: 'ログアウトしました'
    end
end
