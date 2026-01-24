require "application_system_test_case"

class PracowniksTest < ApplicationSystemTestCase
  setup do
    @pracownik = pracowniks(:one)
  end

  test "visiting the index" do
    visit pracowniks_url
    assert_selector "h1", text: "Pracowniks"
  end

  test "should create pracownik" do
    visit pracowniks_url
    click_on "New pracownik"

    fill_in "Imie", with: @pracownik.imie
    fill_in "Nazwisko", with: @pracownik.nazwisko
    fill_in "Stanowisko", with: @pracownik.stanowisko
    click_on "Create Pracownik"

    assert_text "Pracownik was successfully created"
    click_on "Back"
  end

  test "should update Pracownik" do
    visit pracownik_url(@pracownik)
    click_on "Edit this pracownik", match: :first

    fill_in "Imie", with: @pracownik.imie
    fill_in "Nazwisko", with: @pracownik.nazwisko
    fill_in "Stanowisko", with: @pracownik.stanowisko
    click_on "Update Pracownik"

    assert_text "Pracownik was successfully updated"
    click_on "Back"
  end

  test "should destroy Pracownik" do
    visit pracownik_url(@pracownik)
    click_on "Destroy this pracownik", match: :first

    assert_text "Pracownik was successfully destroyed"
  end
end
