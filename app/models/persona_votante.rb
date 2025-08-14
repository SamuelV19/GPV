class PersonaVotante < ApplicationRecord
  self.table_name = "personas_votantes"

  belongs_to :barrio
  belongs_to :puesto_votacion, class_name: "PuestoVotacion"
  belongs_to :lider

  delegate :municipio, to: :barrio
  delegate :nombre, to: :municipio, prefix: true, allow_nil: true 

  validates :primer_nombre, :primer_apellido, :documento, :barrio, :puesto_votacion, :lider, presence: true
  validates :documento, uniqueness: true
  validates :documento, format: { with: /\A[\dA-Za-z\-\_]+\z/, message: "solo puede contener números, letras, guiones o guion bajo" }
  validate :puesto_belongs_to_barrio
  validate :barrio_belongs_to_municipio_of_lider

  scope :activos, -> { where(activo: true) }
  scope :por_lider, ->(lider_id) { where(lider_id: lider_id) }
  scope :por_barrio, ->(barrio_id) { where(barrio_id: barrio_id) }
  scope :por_puesto, ->(puesto_id) { where(puesto_votacion_id: puesto_id) }
  scope :buscar_por_nombre, ->(q) {
    where("LOWER(primer_nombre || ' ' || COALESCE(segundo_nombre,'') || ' ' || primer_apellido || ' ' || COALESCE(segundo_apellido,'')) LIKE ?", "%#{q.to_s.downcase}%")
  }
  scope :por_documento, ->(doc) { where(documento: doc) }


  def self.ransackable_attributes(auth_object = nil)
    %w[
      id primer_nombre segundo_nombre primer_apellido segundo_apellido documento
      fecha_nacimiento telefono direccion barrio_id puesto_votacion_id lider_id activo
      created_at updated_at
    ]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[barrio puesto_votacion lider]
  end


  def nombre_completo
    [primer_nombre, segundo_nombre, primer_apellido, segundo_apellido].compact.reject(&:blank?).join(" ")
  end

  def edad(on_date = Date.current)
    return nil unless fecha_nacimiento
    dob = fecha_nacimiento
    age = on_date.year - dob.year
    age -= 1 if on_date < dob + age.years
    age
  end

  private

  def puesto_belongs_to_barrio
    return if puesto_votacion.nil? || barrio.nil?
    if puesto_votacion.barrio_id != barrio.id
      errors.add(:puesto_votacion, "debe pertenecer al mismo barrio que la persona")
    end
  end

  def barrio_belongs_to_municipio_of_lider
    return if lider.nil? || barrio.nil?
    if lider.municipio_id != barrio.municipio_id
      errors.add(:lider, "debe pertenecer al mismo municipio que el barrio de la persona")
    end
  end

  accepts_nested_attributes_for :barrio
  accepts_nested_attributes_for :puesto_votacion
  accepts_nested_attributes_for :lider
end
