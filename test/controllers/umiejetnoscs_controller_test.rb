require "test_helper"

class UmiejetnoscsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @umiejetnosc = umiejetnoscs(:one)
  end

  test "should get index" do
    get umiejetnoscs_url
    assert_response :success
  end

  test "should get new" do
    get new_umiejetnosc_url
    assert_response :success
  end

  test "should create umiejetnosc" do
    assert_difference("Umiejetnosc.count") do
      post umiejetnoscs_url, params: { umiejetnosc: { nazwa: @umiejetnosc.nazwa } }
    end

    assert_redirected_to umiejetnosc_url(Umiejetnosc.last)
  end

  test "should show umiejetnosc" do
    get umiejetnosc_url(@umiejetnosc)
    assert_response :success
  end

  test "should get edit" do
    get edit_umiejetnosc_url(@umiejetnosc)
    assert_response :success
  end

  test "should update umiejetnosc" do
    patch umiejetnosc_url(@umiejetnosc), params: { umiejetnosc: { nazwa: @umiejetnosc.nazwa } }
    assert_redirected_to umiejetnosc_url(@umiejetnosc)
  end

  test "should destroy umiejetnosc" do
    assert_difference("Umiejetnosc.count", -1) do
      delete umiejetnosc_url(@umiejetnosc)
    end

    assert_redirected_to umiejetnoscs_url
  end
end
