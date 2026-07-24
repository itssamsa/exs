defmodule ReservaHotel do
  def main do
    noches =
      "Ingrese el número de noches: "
      |> Util.ingresar(:entero)

    tipo_cliente =
      "Ingrese el tipo de cliente (frecuente / corporativo / ocasional): "
      |> Util.ingresar(:texto)

    temporada =
      "Ingrese la temporada (alta / baja): "
      |> Util.ingresar(:texto)

    calcular_reserva(noches, tipo_cliente, temporada)
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  def calcular_reserva(noches, tipo_cliente, temporada) do
    tarifa = obtener_tarifa(noches)
    subtotal = noches * tarifa
    descuento = subtotal * obtener_descuento(tipo_cliente)
    recargo = calcular_recargo(subtotal - descuento, temporada)
    total = subtotal - descuento + recargo

    {tarifa, subtotal, descuento, recargo, total}
  end

  # ✅ guards
  def obtener_tarifa(noches) when noches <= 2, do: 120_000
  def obtener_tarifa(noches) when noches <= 5, do: 100_000
  def obtener_tarifa(_), do: 85_000

  # ✅ pattern matching
  def obtener_descuento(tipo) do
    case String.downcase(tipo) do
      "frecuente" -> 0.20
      "corporativo" -> 0.15
      "ocasional" -> 0
      _ -> 0
    end
  end

  # ✅ cond
  def calcular_recargo(base, temporada) do
    cond do
      String.downcase(temporada) == "alta" -> base * 0.25
      true -> 0
    end
  end

  def generar_mensaje({tarifa, subtotal, descuento, recargo, total}) do
    """
    Tarifa base por noche: #{tarifa}
    Subtotal: #{subtotal}
    Descuento: #{descuento}
    Recargo: #{recargo}
    Total a pagar: #{total}
    """
  end
end

ReservaHotel.main()
