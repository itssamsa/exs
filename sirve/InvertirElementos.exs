defmodule InvertirElementos do
def invertir(lista), do: invertir_tail(lista, [])

  defp invertir_tail([], acum), do: acum
  defp invertir_tail([head | tail], acum) do
    invertir_tail(tail, [head | acum])
  end
end

IO.inspect InvertirElementos.invertir([1, 2, 3, 4, 5]) # Output: [5, 4, 3, 2, 1]
