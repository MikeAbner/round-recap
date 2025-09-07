require "test_helper"

class CreatePlayerTest < ActiveSupport::TestCase
  test "creates player with valid params" do
    result = CreatePlayer.call(name: "Test", email: "test@example.com", password: "password", password_confirmation: "password")
    assert result.success?
    assert result.player.persisted?
  end

  test "fails with missing name" do
    result = CreatePlayer.call(name: nil, email: "test@example.com", password: "password", password_confirmation: "password")
    assert_not result.success?
    assert_equal "Name is required", result.error
  end

  test "fails with password mismatch" do
    result = CreatePlayer.call(name: "Test", email: "test@example.com", password: "password", password_confirmation: "wrong")
    assert_not result.success?
    assert_equal "Password and Password Confirmation do not match", result.error
  end
end
