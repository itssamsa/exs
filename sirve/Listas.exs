defmodule Listas do
  def sumar([]), do: 0 # casao base:  la suma de una lista vacía es 0
  def sumar([head | tail]) do head + sumar(tail)
   # suma el primer elemento (head) con la suma del resto de la lista (tail)
  end

  # Recursividad POR COLA
   def sumar(lista), do: sumar(lista, 0)

  defp sumar([], acumulado), do: acumulado
  defp sumar([head | tail], acumulado), do: sumar(tail, head + acumulado)
end

# Ejemplo de uso:
IO.puts Listas.sumar([1, 2, 3, 4]) # Output: 10
