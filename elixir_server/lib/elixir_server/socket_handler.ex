defmodule ElixirServer.SocketHandler do
  @behaviour :cowboy_websocket

  def init(req, state), do: {:cowboy_websocket, req, state}
  def websocket_init(state), do: {:ok, state}
  def websocket_handle({:text, message}, state), do: {:reply, {:text, message}, state}
  def websocket_info(_info, state), do: {:ok, state}
end