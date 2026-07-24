# Mapa original
usuario = %{nombre: "Carlos", edad: 30}

# Acceso por clave
usuario.nombre  # "Carlos"
usuario[:nombre]  # "Carlos"

# Actualizar un valor en el mapa (siempre crea un nuevo mapa)
mayor = %{usuario | edad: 31}
IO.inspect(mayor, label: "Mapa actualizado") # %{nombre: "Carlos", edad: 31}

# El mapa original sigue igual
IO.inspect(usuario, label: "Mapa original") # %{nombre: "Carlos", edad: 30}
