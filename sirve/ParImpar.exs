defmodule ParImpar do
  def main do
    "ingrese un valor mayor o igual a 0"
    |> Util.ingresar(:entero)
    |> determinar_par?()
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  # def determinar_par?(0), do: true
  # def determinar_par?(1), do: false
  # def determinar_par?(n), do: determinar_par? (n - 2)

  # otra
  # defp determinar_par?(n), do: determinar_par?(0, n)

  # defp determinar_par?(m, n) when m * 2 == n, do: true
  # defp determinar_par?(m, n) when m * 2 > n, do: false
  # defp determinar_par?(m, n), do: determinar_par?(m + 1, n)

  #otra
  defp determinar_par?(0), do: true
  defp determinar_par?(n), do: determinar_impar?(n - 1)

  defp determinar_impar?(0), do: false
  defp determinar_impar?(n), do: determinar_par?(n - 1)

  def generar_mensaje(true), do: "El número es par"
  def generar_mensaje(false), do: "El número es impar"
  end

ParImpar.main()
