require "application_system_test_case"

class UmiejetnoscsTest < ApplicationSystemTestCase
  setup do
    @umiejetnosc = umiejetnoscs(:one)
  end

  test "visiting the index" do
    visit umiejetnoscs_url
    assert_selector "h1", text: "Umiejetnoscs"
  end

  test "should create umiejetnosc" do
    visit umiejetnoscs_url
    click_on "New umiejetnosc"

    fill_in "Nazwa", with: @umiejetnosc.nazwa
    click_on "Create Umiejetnosc"

    assert_text "Umiejetnosc was successfully created"
    click_on "Back"
  end

  test "should update Umiejetnosc" do
    visit umiejetnosc_url(@umiejetnosc)
    click_on "Edit this umiejetnosc", match: :first

    fill_in "Nazwa", with: @umiejetnosc.nazwa
    click_on "Update Umiejetnosc"

    assert_text "Umiejetnosc was successfully updated"
    click_on "Back"
  end

  test "should destroy Umiejetnosc" do
    visit umiejetnosc_url(@umiejetnosc)
    click_on "Destroy this umiejetnosc", match: :first

    assert_text "Umiejetnosc was successfully destroyed"
  end
end
