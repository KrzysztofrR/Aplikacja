class PracowniksController < ApplicationController
  before_action :set_pracownik, only: %i[ show edit update destroy ]

  # GET /pracowniks or /pracowniks.json
  def index
    @pracowniks = Pracownik.all
  end

  # GET /pracowniks/1 or /pracowniks/1.json
  def show
  end

  # GET /pracowniks/new
  def new
    @pracownik = Pracownik.new
  end

  # GET /pracowniks/1/edit
  def edit
  end

  # POST /pracowniks or /pracowniks.json
  def create
    @pracownik = Pracownik.new(pracownik_params)

    respond_to do |format|
      if @pracownik.save
        format.html { redirect_to @pracownik, notice: "Pracownik was successfully created." }
        format.json { render :show, status: :created, location: @pracownik }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @pracownik.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /pracowniks/1 or /pracowniks/1.json
  def update
    respond_to do |format|
      if @pracownik.update(pracownik_params)
        format.html { redirect_to @pracownik, notice: "Pracownik was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @pracownik }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @pracownik.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /pracowniks/1 or /pracowniks/1.json
  def destroy
    @pracownik.destroy!

    respond_to do |format|
      format.html { redirect_to pracowniks_path, notice: "Pracownik was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_pracownik
      @pracownik = Pracownik.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def pracownik_params
      params.expect(pracownik: [ :imie, :nazwisko, :stanowisko, umiejetnosc_ids: [] ])
    end
end
