ActiveAdmin.register Lider do
  permit_params :nombre, :apellido, :documento, :municipio_id, :telefono, :correo_electronico, :activo, :observaciones

  filter :nombre
  filter :apellido
  filter :documento
  filter :municipio
  filter :activo

  index do
    selectable_column
    id_column
    column :nombre
    column :apellido
    column :documento
    column :municipio
    column :activo
    actions
  end

  form do |f|
    f.inputs do
      f.input :municipio, as: :select,
              collection: Municipio.all.map { |m| [m.nombre, m.id] },
              include_blank: false,
              hint: link_to("➕ Crear nuevo Municipio", new_admin_municipio_path, target: "_blank", style: "font-weight:bold; color:#1a73e8;")

      f.input :nombre
      f.input :apellido
      f.input :documento
      f.input :telefono
      f.input :correo_electronico
      f.input :activo
      f.input :observaciones
    end
    f.actions
  end
  controller do
    def create
      super do |success, _failure|
        success.html do
          redirect_to new_admin_lider_path, notice: '¡Líder creado correctamente! Puedes crear otro.'
        end
      end
    end
  end
end
