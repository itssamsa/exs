defmodule DatosLogicos5 do
  def main do
    "Ingresar el código del cupón: "
    |> Util.ingresar(:texto)
    |> validar_cupon()
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  def validar_cupon(cupon) do
    []
    |> validar_longitud(cupon)
    |> validar_mayuscula(cupon)
    |> validar_numero(cupon)
    |> validar_espacios(cupon)
    |> construir_resultado()
  end


  def validar_longitud(errores, cupon) do
    if String.length(cupon) >= 10 do
      errores
    else
      errores ++ ["debe tener al menos 10 caracteres"]
    end
  end

  def validar_mayuscula(errores, cupon) do
    if cupon != String.downcase(cupon) do
      errores
    else
      errores ++ ["debe contener al menos una letra mayúscula"]
    end
  end

  def validar_numero(errores, cupon) do
    if String.contains?(cupon, ["0","1","2","3","4","5","6","7","8","9"]) do
      errores
    else
      errores ++ ["debe contener al menos un número"]
    end
  end

  def validar_espacios(errores, cupon) do
    if cupon == String.replace(cupon, " ", "") do
      errores
    else
      errores ++ ["no debe contener espacios"]
    end
  end

  def construir_resultado([]) do
    {:ok, "Cupón válido"}
  end

  def construir_resultado(errores) do
    mensaje =
      errores
      |> Enum.join(" y ")

    {:error, "El cupón #{mensaje}"}
  end

  def generar_mensaje({:ok, mensaje}) do
    mensaje
  end

  def generar_mensaje({:error, mensaje}) do
    mensaje
  end
end
