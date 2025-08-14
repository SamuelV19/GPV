ActiveAdmin.register PuestoVotacion do
  permit_params :nombre, :codigo, :barrio_id, :direccion, :capacidad, :observaciones

  filter :nombre
  filter :codigo
  filter :barrio
  filter :created_at

  index do
    selectable_column
    id_column
    column :nombre
    column :codigo
    column :barrio
    column :direccion
    column :capacidad
    actions
  end

  form do |f|
    f.inputs do
      f.input :barrio, as: :select,
              collection: Barrio.all.map { |b| [b.nombre, b.id] },
              include_blank: false,
              hint: link_to("➕ Crear nuevo Barrio", new_admin_barrio_path, target: "_blank", style: "font-weight:bold; color:#1a73e8;")

      f.input :nombre
      f.input :codigo
      f.input :direccion
      f.input :capacidad
      f.input :observaciones
    end
    f.actions
  end
  controller do
    def create
      super do |success, _failure|
        success.html do
          redirect_to new_admin_puesto_votacion_path, notice: '¡Puesto creado correctamente! Puedes crear otro.'
        end
      end
    end
  end
end
