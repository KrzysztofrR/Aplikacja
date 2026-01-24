class UmiejetnoscsController < ApplicationController
  before_action :set_umiejetnosc, only: %i[ show edit update destroy ]

  # GET /umiejetnoscs or /umiejetnoscs.json
  def index
    @umiejetnoscs = Umiejetnosc.all
  end

  # GET /umiejetnoscs/1 or /umiejetnoscs/1.json
  def show
  end

  # GET /umiejetnoscs/new
  def new
    @umiejetnosc = Umiejetnosc.new
  end

  # GET /umiejetnoscs/1/edit
  def edit
  end

  # POST /umiejetnoscs or /umiejetnoscs.json
  def create
    @umiejetnosc = Umiejetnosc.new(umiejetnosc_params)

    respond_to do |format|
      if @umiejetnosc.save
        format.html { redirect_to @umiejetnosc, notice: "Umiejetnosc was successfully created." }
        format.json { render :show, status: :created, location: @umiejetnosc }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @umiejetnosc.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /umiejetnoscs/1 or /umiejetnoscs/1.json
  def update
    respond_to do |format|
      if @umiejetnosc.update(umiejetnosc_params)
        format.html { redirect_to @umiejetnosc, notice: "Umiejetnosc was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @umiejetnosc }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @umiejetnosc.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /umiejetnoscs/1 or /umiejetnoscs/1.json
  def destroy
    @umiejetnosc.destroy!

    respond_to do |format|
      format.html { redirect_to umiejetnoscs_path, notice: "Umiejetnosc was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_umiejetnosc
      @umiejetnosc = Umiejetnosc.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def umiejetnosc_params
      params.expect(umiejetnosc: [ :nazwa ])
    end
end
