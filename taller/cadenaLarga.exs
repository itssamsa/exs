defmodule Cadenas do

  def mas_larga([head | tail]) do
    comparar(tail, head)
  end

  def comparar([], mayor), do: mayor

  def comparar([head | tail], mayor) do
    if String.length(head) > String.length(mayor) do
      comparar(tail, head)
    else
      comparar(tail, mayor)
    end
  end
end

IO.puts Cadenas.mas_larga(["profesor", "rana", "sapo"])
