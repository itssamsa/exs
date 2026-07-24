# Tupla original
persona = {"Carlos", 25, "México"}

# Desestructurar la tupla usando Pattern Matching
{nombre, edad, pais} = persona

IO.puts("Nombre: #{nombre}") # Nombre: Carlos
IO.puts("Edad: #{edad}")     # Edad: 25
IO.puts("País: #{pais}")     # País: México

# Ejemplo de Pattern Matching en asignación
{estado, valor} = {:ok, "Éxito"}
IO.puts("Estado: #{estado}, Valor: #{valor}") # Estado: ok, Valor: Éxito

# Si el Pattern Matching falla, se produce un error
# {estado, valor} = {:error, "Fallo"} # ** (MatchError) no match of right hand side value: {:error, "Fallo"}

# Podemos usar el operador _ para ignorar valores que no nos interesan
{_, edad, _} = persona
IO.puts("Edad sin desestructurar todo: #{edad}") # Edad sin desestructurar todo: 25
