#Por último, se muestra cómo implementar una función map que aplica una función dada a cada elemento de una lista.

defmodule Listas do
  # Caso base: si la lista está vacía, se devuelve una lista vacía
  def map([], _funcion), do: []

  # Caso recursivo: se aplica la función al head y se sigue con el tail
  def map([head | tail], funcion) do
    [funcion.(head) | map(tail, funcion)]
  end
end
IO.inspect(Listas.map([1, 2, 3, 4, 5], &(&1 * 2))) # Debería imprimir [2, 4, 6, 8, 10]
