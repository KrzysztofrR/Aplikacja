require "test_helper"

class OpiniaControllerTest < ActionDispatch::IntegrationTest
  setup do
    @opinium = opinia(:one)
  end

  test "should get index" do
    get opinia_url
    assert_response :success
  end

  test "should get new" do
    get new_opinium_url
    assert_response :success
  end

  test "should create opinium" do
    assert_difference("Opinium.count") do
      post opinia_url, params: { opinium: { Pracownik_id: @opinium.Pracownik_id, komentarz: @opinium.komentarz, ocena: @opinium.ocena } }
    end

    assert_redirected_to opinium_url(Opinium.last)
  end

  test "should show opinium" do
    get opinium_url(@opinium)
    assert_response :success
  end

  test "should get edit" do
    get edit_opinium_url(@opinium)
    assert_response :success
  end

  test "should update opinium" do
    patch opinium_url(@opinium), params: { opinium: { Pracownik_id: @opinium.Pracownik_id, komentarz: @opinium.komentarz, ocena: @opinium.ocena } }
    assert_redirected_to opinium_url(@opinium)
  end

  test "should destroy opinium" do
    assert_difference("Opinium.count", -1) do
      delete opinium_url(@opinium)
    end

    assert_redirected_to opinia_url
  end
end
