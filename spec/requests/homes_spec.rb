require 'rails_helper'

RSpec.describe "Homes", type: :request do
  describe "GET /" do
    it "未ログインなら表示される" do
      get root_path
      expect(response).to have_http_status(:success)
    end
    it "ログイン済みならダッシュボードにリダイレクトされる" do
      sign_in create(:user)
      get root_path
      expect(response).to redirect_to(dashboard_path)
    end
  end
end
