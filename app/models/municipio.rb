class Municipio < ApplicationRecord
  has_many :barrios, dependent: :restrict_with_error
  has_many :lideres,dependent: :restrict_with_error

  validates :nombre, presence: true, uniqueness: { case_sensitive: false }
  validates :codigo, uniqueness: true, allow_nil: true

  scope :con_barrios, -> { includes(:barrios).where.not(barrios: { id: nil }) }
  scope :activos, -> { where("EXISTS (SELECT 1 FROM lideres WHERE lideres.municipio_id = municipios.id AND lideres.activo = true)") }

  def self.ransackable_attributes(auth_object = nil)
    %w[id nombre codigo created_at updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[barrios lideres]
  end


  def to_s
    nombre
  end
end
