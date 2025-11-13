class SessionsController < ApplicationController
    def create
        auth_hash = request.env['omniauth.auth']

        session[:user] = {
            auth_hash['provider'] => {
                uid: auth_hash['uid'],
                info: auth_hash['info']
            }
        }

        Rails.logger.info "session[:user]: #{session[:user].inspect}"

        redirect_to root_path, notice: 'ログインしました'
    end

    def destroy
        session[:user] = nil
        redirect_to root_path, notice: 'ログアウトしました'
    end
end
