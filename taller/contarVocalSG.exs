defmodule ContarVocales do

  def contar_vocales(texto) do
    texto = String.downcase(texto)
    lista = String.graphemes(texto)
    contar(lista)
  end

  def contar([]), do: 0

  def contar([letra | resto]) do
    if letra in ["a","e","i","o","u"] do
      1 + contar(resto)
    else
      contar(resto)
    end
  end
end





IO.puts(ContarVocales.contar_vocales("Sapo"))
