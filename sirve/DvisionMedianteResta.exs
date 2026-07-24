defmodule division do
  def main do
    dividir(10, 2)
    |> generar_mensaje()
    |> IO.puts()
  end

  def dividir (_, _, _) do
    {:error, "No se puede dividir por cero"}
  end

  def dividir (dividendo, divisor) do
    dividendo - divisor
  end
end
