defmodule Perfecto do

  def es_perfecto(n) do
    suma = suma_divisores(n, 1, 0)
    suma == n
  end

  def suma_divisores(n, i, acumulado) do
    cond do
      i == n -> acumulado

      rem(n, i) == 0 ->
        suma_divisores(n, i + 1, acumulado + i)

      true ->
        suma_divisores(n, i + 1, acumulado)
    end
  end

end



IO.puts(Perfecto.es_perfecto(6))
