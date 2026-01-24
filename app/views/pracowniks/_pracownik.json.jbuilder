json.extract! pracownik, :id, :imie, :nazwisko, :stanowisko, :created_at, :updated_at
json.url pracownik_url(pracownik, format: :json)
