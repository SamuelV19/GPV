class PuestoVotacion < ApplicationRecord
  self.table_name = "puestos_votacion"

  belongs_to :barrio
  has_many :personas_votantes, dependent: :restrict_with_error

  validates :nombre, presence: true, uniqueness: { scope: :barrio_id, case_sensitive: false }
  validates :barrio, presence: true

  scope :por_barrio, ->(barrio_id) { where(barrio_id: barrio_id) }

  def self.ransackable_attributes(auth_object = nil)
    %w[id nombre codigo barrio_id direccion capacidad created_at updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[barrio personas_votantes]
  end


  def to_s
    nombre
  end
end
