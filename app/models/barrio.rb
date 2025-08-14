class Barrio < ApplicationRecord
  belongs_to :municipio
  has_many :puestos_votacion, dependent: :restrict_with_error
  has_many :personas_votantes, dependent: :restrict_with_error

  validates :nombre, presence: true, uniqueness: { scope: :municipio_id, case_sensitive: false }
  validates :municipio, presence: true

  scope :por_municipio, ->(municipio_id) { where(municipio_id: municipio_id) }
  scope :con_personas, -> { joins(:personas_votantes).distinct }


  def self.ransackable_attributes(auth_object = nil)
    %w[id nombre municipio_id created_at updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[municipio puestos_votacion personas_votantes]
  end


  def to_s
    nombre
  end
end
