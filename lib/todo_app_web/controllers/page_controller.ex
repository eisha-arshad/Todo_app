defmodule TodoAppWeb.PageController do
  use TodoAppWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end

  def todo(conn, _params) do
    render(conn, :todo)
  end

  def notes(conn, _params) do
    render(conn, :notes)
  end
end
