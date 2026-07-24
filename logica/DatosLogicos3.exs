defmodule DatosLogicos3 do
  def main do
    "Ingresar el tipo de bolsa del cliente: "
    |> Util.ingresar(:texto)
    |> obtener_porcentaje_descuento()
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  def obtener_porcentaje_descuento(tipo) do
    case String.downcase(tipo) do
      "plastica" -> 0.02
      "biodegradable" -> 0.12
      "reutilizable" -> 0.17
      _ -> 0.0
    end
  end

  def generar_mensaje(porcentaje) do
    "El porcentaje es de #{porcentaje}"
  end
end
