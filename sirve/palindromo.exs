defmodule palindromo do
  def es_palindromo?(cadena) do
    cadena_sin_espacios = String.replace(cadena, " ", "")
    cadena_invertida = String.reverse(cadena_sin_espacios)
    cadena_sin_espacios == cadena_invertida
  end
end
