defmodule Descuentos do

  def main do
    marca =
      "Ingrese la marca del televisor: "
      |> Util.ingresar(:texto)
      |> String.downcase()

    precio =
      "Ingrese el precio del televisor: "
      |> Util.ingresar(:real)

    {marca, precio}
    |> calcular_descuento()
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  defp calcular_descuento({"kalley", _}), do: 0.05
  defp calcular_descuento({"samsung", _}), do: 0.07
  defp calcular_descuento({_, precio}) when precio > 3.000000, do: 0.10
  defp calcular_descuento(_), do: 0.0

  defp generar_mensaje(porcentaje),
    do: "El descuento aplicado es #{porcentaje * 100}%."
end

Descuentos.main()
