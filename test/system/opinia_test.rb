require "application_system_test_case"

class OpiniaTest < ApplicationSystemTestCase
  setup do
    @opinium = opinia(:one)
  end

  test "visiting the index" do
    visit opinia_url
    assert_selector "h1", text: "Opinia"
  end

  test "should create opinium" do
    visit opinia_url
    click_on "New opinium"

    fill_in "Pracownik", with: @opinium.Pracownik_id
    fill_in "Komentarz", with: @opinium.komentarz
    fill_in "Ocena", with: @opinium.ocena
    click_on "Create Opinium"

    assert_text "Opinium was successfully created"
    click_on "Back"
  end

  test "should update Opinium" do
    visit opinium_url(@opinium)
    click_on "Edit this opinium", match: :first

    fill_in "Pracownik", with: @opinium.Pracownik_id
    fill_in "Komentarz", with: @opinium.komentarz
    fill_in "Ocena", with: @opinium.ocena
    click_on "Update Opinium"

    assert_text "Opinium was successfully updated"
    click_on "Back"
  end

  test "should destroy Opinium" do
    visit opinium_url(@opinium)
    click_on "Destroy this opinium", match: :first

    assert_text "Opinium was successfully destroyed"
  end
end
