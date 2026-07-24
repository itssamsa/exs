defmodule Listas do
  def maximo([head | tail]), do: maximo(tail, head) # Se inicia la búsqueda con el primer elemento como el mayor

  defp maximo([], mayor), do: mayor # Caso base: si la lista está vacía, se devuelve el mayor encontrado
  defp maximo([head | tail], mayor) when head > mayor, do: maximo(tail, head) # Si el head es mayor, se actualiza el mayor
  defp maximo([_head | tail], mayor), do: maximo(tail, mayor) # Si no, se sigue con el mismo mayor y se sigue recorriendo la lista
end
IO.puts(Listas.maximo([3, 1, 4, 1, 5, 9])) # Debería imprimir 9
