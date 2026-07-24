defmodule ContarCaracteres do

  def contarCaracter(""), do: 0

  def contarCaracter(frase) do
    primer_caracter = String.first(frase)
    resto_frase = String.slice(frase, 1..-1)

    if primer_caracter in ["x", "@"] do
      1 + contarCaracter(resto_frase)
    else
      contarCaracter(resto_frase)
    end
  end

# otra

  def contarCaracteres(frase), do: contarCaracteres(frase, 0)

  def contarCaracteres("", frecuencia), do: frecuencia

  def contarCaracteres(frase, frecuencia) do
    primer_caracter = String.first(frase)
    resto_frase = String.slice(frase, 1..-1)

    if primer_caracter in ["x", "@"] do
      contarCaracteres(resto_frase, frecuencia + 1)
    else
      contarCaracteres(resto_frase, frecuencia)
    end
  end

end
