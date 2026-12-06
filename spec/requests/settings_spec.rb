require 'rails_helper'

RSpec.describe "Settings", type: :request do
  describe "GET /show" do
    it "未ログインならログイン画面にリダイレクトされる" do
      get setting_path
      expect(response).to redirect_to(new_user_session_path)
    end
    it "ログイン済みなら表示できる" do
      sign_in create(:user)
      get setting_path
      expect(response).to have_http_status(:success)
    end
  end
end
