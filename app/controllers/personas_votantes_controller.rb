class PersonasVotantesController < ApplicationController
  def index
    @personas_votantes = PersonaVotante.all

    if params[:nombre].present?
      @personas_votantes = @personas_votantes.where(
        "LOWER(primer_nombre || ' ' || primer_apellido) LIKE ?", 
        "%#{params[:nombre].downcase}%"
      )
    end
    
    if params[:municipio].present?
      @personas_votantes = @personas_votantes
        .joins(barrio: :municipio)
        .where("LOWER(municipios.nombre) LIKE ?", "%#{params[:municipio].downcase}%")
    end
  end
end
