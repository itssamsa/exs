defmodule CarreraCerditos do
  @meta 50

  def main() do
    Util.mostrar_mensaje("INICIANDO CARRERA")

    padre = self()

    Task.async(fn -> cerdito("Cerdito 1", 0, padre) end)
    Task.async(fn -> cerdito("Cerdito 2", 0, padre) end)
    Task.async(fn -> cerdito("Cerdito 3", 0, padre) end)
    Task.async(fn -> cerdito("Cerdito 4", 0, padre) end)

    recibir_posiciones(%{}, false)
  end

  defp cerdito(nombre, posicion, padre) do
    avance = Enum.random(1..3)

    nueva_posicion = posicion + avance

    send(padre, {:posicion, nombre, nueva_posicion})

    :timer.sleep(Enum.random(100..500))

    if nueva_posicion >= @meta do
      send(padre, {:ganador, nombre})
    else
      cerdito(nombre, nueva_posicion, padre)
    end
  end

  defp recibir_posiciones(posiciones, true) do
    :ok
  end

  defp recibir_posiciones(posiciones, false) do
    receive do

      {:posicion, nombre, posicion} ->

        nuevas_posiciones =
          Map.put(posiciones, nombre, posicion)

        mostrar_carrera(nuevas_posiciones)

        recibir_posiciones(nuevas_posiciones, false)

      {:ganador, nombre} ->

        Util.mostrar_mensaje("")
        Util.mostrar_mensaje("GANADOR: #{nombre}")

        recibir_posiciones(posiciones, true)
    end
  end

  defp mostrar_carrera(posiciones) do
    IO.write("\e[H\e[2J")

    Enum.each(posiciones, fn {nombre, posicion} ->

      pista =
        String.duplicate("-", posicion) <>
        "🐷"

      Util.mostrar_mensaje("#{nombre}: #{pista}")

    end)
  end
end

CarreraCerditos.main()
