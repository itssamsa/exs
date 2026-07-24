lista = [1, 2, 3, 4, 5]

# Desestructurar con Pattern Matching
[cabeza | cola] = lista
IO.puts("Cabeza: #{cabeza}") # Cabeza: 1
IO.inspect(cola, label: "Cola") # [2, 3, 4, 5]

# Otro ejemplo: solo obtener los dos primeros elementos y el resto
[primero, segundo | resto] = [10, 20, 30, 40]
IO.puts("Primero: #{primero}")   # Primero: 10
IO.puts("Segundo: #{segundo}")   # Segundo: 20
IO.inspect(resto, label: "Resto") # [30, 40]

# Intentar desestructurar una lista vacía producirá un error
# [cabeza | cola] = [] # ** (MatchError) no match of right hand side value: []
