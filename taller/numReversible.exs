defmodule Reversible do

  def es_reversible(n) when is_integer(n) and n > 0 do   # nuevo -> integer
    inverso = invertir(n, 0)
    suma = n + inverso
    todos_impares?(suma)
  end

  def es_reversible(_), do: false

  def invertir(0, acc), do: acc

  def invertir(n, acc) do
    digito = rem(n, 10)
    invertir(div(n, 10), acc * 10 + digito)
  end

  def todos_impares?(0), do: true

  def todos_impares?(n) do
    digito = rem(n, 10)

    if rem(digito, 2) == 0 do
      false
    else
      todos_impares?(div(n, 10))
    end
  end
end




IO.puts Reversible.es_reversible(36)
