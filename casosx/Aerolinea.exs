defmodule Aerolinea do
  def main do
    destino =
      "Ingresar destino (bogota, medellin, cartagena, san_andres): "
      |> Util.ingresar(:texto)
      |> String.downcase()
      |> String.to_atom()

    silla =
      "¿Desea selección de silla? (si/no): "
      |> Util.ingresar(:texto)
      |> String.downcase()

    maleta =
      "¿Desea maleta de bodega? (si/no): "
      |> Util.ingresar(:texto)
      |> String.downcase()

    seguro =
      "¿Desea seguro de viaje? (si/no): "
      |> Util.ingresar(:texto)
      |> String.downcase()

    {total, mensaje_auto} =
      calcular_total(destino, silla, maleta, seguro)

    generar_mensaje(total, mensaje_auto)
    |> Util.mostrar_mensaje()
  end

  def calcular_total(destino, silla, maleta, seguro) do
    base = tarifa_base(destino)

    cargo_silla = cargo_silla(silla)
    {cargo_maleta, auto?} = cargo_maleta(destino, maleta)
    cargo_seguro = cargo_seguro(seguro)

    total = base + cargo_silla + cargo_maleta + cargo_seguro

    mensaje =
      if auto? do
        "La maleta fue agregada automáticamente por el destino."
      else
        "No se agregaron cargos automáticos."
      end

    {total, mensaje}
  end

  def tarifa_base(:bogota), do: 120.000
  def tarifa_base(:medellin), do: 100.000
  def tarifa_base(:cartagena), do: 150.000
  def tarifa_base(:san_andres), do: 200.000
  def tarifa_base(_), do: 0

  def cargo_silla("si"), do: 15.000
  def cargo_silla(_), do: 0

  def cargo_seguro("si"), do: 12.000
  def cargo_seguro(_), do: 0

  def cargo_maleta(:san_andres, _), do: {45.000, true}
  def cargo_maleta(_, "si"), do: {45.000, false}
  def cargo_maleta(_, _), do: {0, false}

  def generar_mensaje(total, mensaje_auto) do
    """
    Total a pagar: #{total}
    #{mensaje_auto}
    """
  end
end
