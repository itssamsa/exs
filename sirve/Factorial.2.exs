defmodule Fibonacci do
  def main do
    "Ingrese valor mayor a 0: "
    |> Util.ingresar(:entero)
    |> determinar_termino_fabonacci()
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  # defp determinar_termino_fabonacci(0), do: 0
  # defp determinar_termino_fabonacci(1), do: 1

  # defp determinar_termino_fabonacci(n) do
  #   determinar_termino_fabonacci(n - 1) + determinar_termino_fabonacci(n - 2)
  # end

  #____________________________________________________

  defp determinar_termino_fabonacci(0, _, _), do: 0
  defp determinar_termino_fabonacci(1, b, _), do: b
  defp determinar_termino_fabonacci(n, b, a) do
    determinar_termino_fabonacci(n - 1, b + a, b)
  end

  defp determinar_termino_fabonacci(n) do
    determinar_termino_fabonacci(n, 1, 0)
  end

#   # RECUERSIVIDAD POR COLA
#   def fibonacci(n), do: fibonacci(n, 0, 1) # Se inician los dos primeros números de la secuencia

#   defp fibonacci(0, a, _b), do: a # Caso base: si n es 0, se devuelve el primer número
#   defp fibonacci(n, a, b), do: fibonacci(n - 1, b, a + b) # Se avanza en la secuencia, actualizando los dos últimos números
# end

  defp generar_mensaje(termino_fibonacci) do
    "El término de la secuencia de Fibonacci es: #{termino_fibonacci}"
  end
end

Fibonacci.main()
