ActiveAdmin.register Barrio do
  permit_params :nombre, :municipio_id, :observaciones

  filter :nombre
  filter :municipio
  filter :created_at

  index do
    selectable_column
    id_column
    column :nombre
    column :municipio
    column :created_at
    actions
  end

  form do |f|
    f.inputs do
      f.input :municipio, as: :select,
              collection: Municipio.all.map { |m| [m.nombre, m.id] },
              include_blank: false,
              hint: link_to("➕ Crear nuevo Municipio", new_admin_municipio_path, target: "_blank", style: "font-weight:bold; color:#1a73e8;")

      f.input :nombre
      f.input :observaciones
    end
    f.actions
  end
  controller do
    def create
      super do |success, _failure|
        success.html do
          redirect_to new_admin_barrio_path, notice: '¡Barrio creado correctamente! Puedes crear otro.'
        end
      end
    end
  end
end
