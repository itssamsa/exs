defmodule Matematicas do
  def potencia(_, 0), do: 1 # Caso base
  def potencia(a, n) when n > 0, do: a * potencia(a, n - 1) # Caso recursivo
end

# Ejemplo de uso:
IO.puts Matematicas.potencia(2, 3) # Output: 8
