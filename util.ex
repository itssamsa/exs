defmodule Util do
  def mostrar_mensaje(mensaje) do
    IO.puts(mensaje)
  end

 def ingresar(mensaje, :texto) do
   mensaje
   |> IO.gets()
   |> String.trim()
 end

#  def ingresar(mensaje, :entero) do
#    try do
#      mensaje
#      |> ingresar(:texto)
#      |> String.to_integer()
#    rescue
#      ArgumentError ->
#        "Error, se espera que ingrese un número entero\n"
#        |> mostrar_error()
#
#        mensaje
#        |> ingresar(:entero)
#    end
#  end
#
#  def ingresar(mensaje, :real) do
#    try do
#      mensaje
#      |> ingresar(:texto)
#      |> String.to_float()
#    rescue
#      ArgumentError ->
#        "Error, se espera que ingrese un número real\n"
#        |> mostrar_error()
#
#        mensaje
#        |> ingresar(:real)
#    end
#  end

  def ingresar(mensaje, :entero), do: ingresar(mensaje,&String.to_integer/1, :entero)
  def ingresar(mensaje, :real), do: ingresar(mensaje,&String.to_float/1, :real)

  def ingresar(mensaje,parser,tipo_dato) do
    try do
      mensaje
      |> ingresar(:texto)
      |> parser.()
    rescue
      ArgumentError ->
        "error se espera que ingrese un numero #{tipo_dato}/n"
        |> mostrar_error()

        mensaje
        |> ingresar(parser, tipo_dato)
    end
  end

  def ingresar(mensaje, :boolean) do
    valor =
      mensaje
      |> ingresar(:texto)
      |> String.downcase()

    Enum.member?(["si", "si", "s"], valor)
  end

  def mostrar_error(mensaje) do
    IO.puts(:standard_error, mensaje)
  end
end
