defmodule Listas do
  def contar_pares([]), do: 0
  def contar_pares([head | tail]) when rem(head, 2) == 0, do: 1 + contar_pares(tail)
  def contar_pares([_ | tail]), do: contar_pares(tail)
end
IO.puts(Listas.contar_pares([1, 2, 3, 4, 5, 6])) # Debería imprimir 3
