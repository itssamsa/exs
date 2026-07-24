defmodule Contador do
  def contar([], _elem), do: 0

  def contar([head | tail], elem) do
    if head == elem do
      1 + contar(tail, elem)
    else
      contar(tail, elem)
    end
  end
end
