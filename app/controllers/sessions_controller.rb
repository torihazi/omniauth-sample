class SessionsController < ApplicationController
    def create
        auth_hash = request.env['omniauth.auth']

        info = auth_hash['info']
        credentials = auth_hash.dig('credentials')

        session[:user] = {
            auth_hash['provider'] => {
                uid: auth_hash['uid'],
                info: info,
                token: credentials&.dig('token'),
                refresh_token: credentials&.dig('refresh_token')
            }
        }

        Rails.logger.info "auth_hash: #{auth_hash.inspect}"

        redirect_to root_path, notice: 'ログインしました'
    end

    def destroy
        session[:user] = nil
        redirect_to root_path, notice: 'ログアウトしました'
    end
end
