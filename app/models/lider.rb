class Lider < ApplicationRecord
    self.table_name = "lideres"

  belongs_to :municipio
  has_many :personas_votantes,dependent: :nullify

  validates :nombre, presence: true
  validates :documento, uniqueness: { scope: :municipio_id, allow_nil: true }

  scope :activos, -> { where(activo: true) }
  scope :por_municipio, ->(municipio_id) { where(municipio_id: municipio_id) }


  def self.ransackable_attributes(auth_object = nil)
    %w[id nombre apellido documento municipio_id telefono correo_electronico activo created_at updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[municipio personas_votantes]
  end


  def nombre_completo
    [nombre, apellido].compact.join(" ")
  end

  def to_s
    nombre_completo
  end
end
