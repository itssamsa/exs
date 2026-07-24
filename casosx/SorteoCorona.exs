defmodule SorteoCorona do

  def main do
    genero =
      "Ingrese el género : "
      |> Util.ingresar(:texto)
      |> String.downcase()

    cajas =
      "Ingrese cantidad de cajas de baldosas: "
      |> Util.ingresar(:entero)

    lavamanos =
      "Ingrese cantidad de lavamanos: "
      |> Util.ingresar(:entero)

    {genero, cajas, lavamanos}
    |> recibe_boleta?()
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  defp recibe_boleta?({"mujer", cajas, _}) when cajas >= 2, do: true
  defp recibe_boleta?({"hombre", _, lavamanos}) when lavamanos >= 1, do: true
  defp recibe_boleta?(_), do: false

  defp generar_mensaje(true),
    do: "El cliente recibe boleta para el sorteo."

  defp generar_mensaje(false),
    do: "El cliente no recibe boleta para el sorteo."
end

SorteoCorona.main()
