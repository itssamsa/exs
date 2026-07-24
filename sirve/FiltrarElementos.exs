#En este ejemplo, se filtran los elementos de una lista que son mayores a un cierto valor límite.
defmodule Listas do
  # Caso base: si la lista está vacía, se devuelve una lista vacía
  def filtrar_mayores([], _limite), do: []

  # Caso recursivo: si el head es mayor que el límite, se incluye en el resultado
  def filtrar_mayores([head | tail], limite) when head > limite do
    [head | filtrar_mayores(tail, limite)]
  end

  # Caso recursivo: si el head no es mayor, se omite y se sigue con el tail
  def filtrar_mayores([_head | tail], limite) do
    filtrar_mayores(tail, limite)
  end
end
IO.inspect(Listas.filtrar_mayores([3, 1, 4, 1, 5, 9], 3)) # Debería imprimir [4, 5, 9]
