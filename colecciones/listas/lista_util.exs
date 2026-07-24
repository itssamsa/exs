# Lista original
lista = [1, 2, 3]

# Tamaño de la lista
length(lista)  # 3

# Obtener el primer elemento (head)
hd(lista)  # 1

# Obtener la lista sin el primer elemento (tail)
tl(lista)  # [2, 3]

# Agregar un elemento al inicio (no modifica la original, crea una nueva).
# Aquí se usa structural sharing para optimizar memoria, usando la cola existente (esto es transparente, elixir lo maneja automáticamente)
nueva = [0 | lista]
IO.inspect(nueva, label: "Nueva lista") #  [0, 1, 2, 3]

# Concatenar dos listas (crea una nueva lista)
otra = lista ++ [4, 5]
IO.inspect(otra, label: "Otra lista") # [1, 2, 3, 4, 5]

# Quitar elementos (también crea una nueva lista)
menos = lista -- [2]
IO.inspect(menos, label: "Lista sin elementos") # [1, 3]

# La lista original sigue igual
# IO.inspect(lista, label: "Lista original") # [1, 2, 3]
