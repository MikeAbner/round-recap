require "test_helper"

class PlayersControllerTest < ActionDispatch::IntegrationTest
  test "should create player with valid params" do
    post players_url, params: { player: { name: "Test", email: "test@example.com", password: "password", password_confirmation: "password" } }, as: :json
    assert_response :created
    assert JSON.parse(@response.body)["id"].present?
  end

  test "should not create player with invalid params" do
    post players_url, params: { player: { name: "", email: "", password: "", password_confirmation: "" } }, as: :json
    assert_response :unprocessable_entity
    assert JSON.parse(@response.body)["errors"].present?
  end
end
