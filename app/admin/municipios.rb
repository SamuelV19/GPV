ActiveAdmin.register Municipio do
  permit_params :nombre, :codigo, :observaciones

  filter :nombre
  filter :codigo
  filter :created_at

  index do
    selectable_column
    id_column
    column :nombre
    column :codigo
    column :created_at
    actions
  end

  form do |f|
    f.inputs do
      f.input :nombre
      f.input :codigo
      f.input :observaciones
    end
    f.actions
  end
  controller do
    def create
      super do |success, _failure|
        success.html do
          redirect_to new_admin_municipio_path, notice: '¡Municipio creado correctamente! Puedes crear otro.'
        end
      end
    end
  end
end
