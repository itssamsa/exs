defmodule Matematicas do
  def multiplicar(_, 0), do: 0
  def multiplicar(a, b) when b > 0, do: a + multiplicar(a, b - 1)
end
