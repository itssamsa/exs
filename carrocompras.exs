defmodule CarritoCompras do
  @nombre_servicio_local :servicio_carrito
  @mensajes [
    {:agregar_item,
      %{ id: 1, nombre: "Mouse", cantidad: 2, precio_unitario: 50000}},

    {:agregar_item,
      %{ id: 2, nombre: "Teclado", cantidad: 1, precio_unitario: 100000 }},

    {:obtener_items},
    {:obtener_total},
    {:eliminar_item, 1},
    {:obtener_items},
    :fin
  ]

  def main() do
    Util.mostrar_mensaje("PROCESO PRINCIPAL")

    @nombre_servicio_local
    |> registrar_servicio()

    iniciar_produccion()
  end

  defp registrar_servicio(nombre_servicio_local),
    do: Process.register(self(), nombre_servicio_local)

  defp iniciar_produccion() do
    pid_carrito =
      spawn(fn ->
        carrito([])
      end)

    enviar_mensajes(pid_carrito)

    recibir_respuestas()
  end

  defp enviar_mensajes(pid_carrito) do
    Enum.each(@mensajes, fn mensaje ->
      enviar_mensaje(pid_carrito, mensaje)
    end)
  end

  defp enviar_mensaje(pid_carrito, mensaje) do
    send(pid_carrito, {self(), mensaje})
  end

  defp recibir_respuestas() do
    receive do
      :fin ->
        :ok

      respuesta ->
        Util.mostrar_mensaje("#{inspect(respuesta)}")
        recibir_respuestas()
    end
  end

  defp carrito(items) do
    receive do

      {pid_cliente, {:agregar_item, item}} -> nuevos_items = [item | items]
        send(pid_cliente, "ITEM AGREGADO")
        carrito(nuevos_items)

      {pid_cliente, {:eliminar_item, id}} -> nuevos_items =
          Enum.filter(items, fn item ->
            item.id != id
          end)

        send(pid_cliente, "ITEM ELIMINADO")

        carrito(nuevos_items)

      {pid_cliente, {:obtener_items}} ->

        send(pid_cliente, items)

        carrito(items)

      {pid_cliente, {:obtener_total}} ->

        total =
          Enum.reduce(items, 0, fn item, acumulador ->
            acumulador +
            (item.cantidad * item.precio_unitario)
          end)

        send(pid_cliente, total)

        carrito(items)

      {pid_cliente, :fin} ->

        send(pid_cliente, :fin)
    end
  end
end

CarritoCompras.main()
