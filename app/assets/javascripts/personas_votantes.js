document.addEventListener("DOMContentLoaded", () => {
  const municipioFilter = document.getElementById("municipio-filter");
  const barrioFilter = document.getElementById("barrio-filter");
  const puestoFilter = document.getElementById("puesto-filter");
  const buscarBtn = document.getElementById("buscar-btn");
  const verTodosBtn = document.getElementById("ver-todos-btn");

  function fetchData() {
    const params = new URLSearchParams({
      municipio_id: municipioFilter.value,
      barrio_id: barrioFilter.value,
      puesto_votacion_id: puestoFilter.value
    });

    fetch(`/personas_votantes.js?${params.toString()}`, {
      headers: { "Accept": "text/javascript" }
    });
  }

  // Evento de buscar
  buscarBtn.addEventListener("click", (e) => {
    e.preventDefault();
    fetchData();
  });

  // Evento de ver todos
  verTodosBtn.addEventListener("click", (e) => {
    e.preventDefault();
    municipioFilter.value = "";
    barrioFilter.value = "";
    puestoFilter.value = "";
    fetchData();
  });
});
