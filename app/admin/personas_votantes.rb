ActiveAdmin.register PersonaVotante do
  permit_params :primer_nombre, :segundo_nombre, :primer_apellido, :segundo_apellido, :documento,
                :fecha_nacimiento, :telefono, :direccion, :barrio_id, :puesto_votacion_id,
                :lider_id, :activo

  filter :documento
  filter :primer_nombre
  filter :primer_apellido
  filter :barrio
  filter :puesto_votacion
  filter :lider
  filter :activo

  index do
    selectable_column
    id_column
    column :documento
    column :nombre_completo
    column :barrio
    column :puesto_votacion
    column :lider
    column :municipio_nombre
    column :activo
    actions
  end

  form do |f|
    f.inputs do
      f.input :primer_nombre
      f.input :segundo_nombre
      f.input :primer_apellido
      f.input :segundo_apellido
      f.input :documento
      f.input :fecha_nacimiento, as: :datepicker
      f.input :telefono
      f.input :direccion

      f.input :barrio, as: :select,
              collection: Barrio.all.map { |b| [b.nombre, b.id] },
              include_blank: false,
              hint: link_to("➕ Crear nuevo Barrio", new_admin_barrio_path, target: "_blank", style: "font-weight:bold; color:#1a73e8;")

      f.input :puesto_votacion, as: :select,
              collection: PuestoVotacion.all.map { |p| [p.nombre, p.id] },
              include_blank: false,
              hint: link_to("➕ Crear nuevo Puesto de Votación", new_admin_puesto_votacion_path, target: "_blank", style: "font-weight:bold; color:#1a73e8;")

      f.input :lider, as: :select,
              collection: Lider.all.map { |l| [l.nombre_completo, l.id] },
              include_blank: false,
              hint: link_to("➕ Crear nuevo Líder", new_admin_lider_path, target: "_blank", style: "font-weight:bold; color:#1a73e8;")

      f.input :activo
    end
    f.actions
  end
  controller do
    def create
      super do |success, _failure|
        success.html do
          redirect_to new_admin_persona_votante_path, notice: '¡Ciudadano creado correctamente! Puedes crear otro.'
        end
      end
    end
  end
end
