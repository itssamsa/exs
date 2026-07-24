defmodule Potencia do
  def es_potencia(n, b) do
    cond do
      n == 1 -> true
      n < 1 or b <= 1 -> false
      rem(n, b) != 0 -> false
      true -> es_potencia(div(n, b), b)
    end
  end
end


IO.puts Potencia.es_potencia(16, 2)
