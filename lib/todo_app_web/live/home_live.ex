defmodule TodoAppWeb.HomeLive do
  use TodoAppWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  def render(assigns) do
    ~H"""
    <Layouts.flash_group flash={@flash} />

    <h1 class="text-2xl font-bold">Home Page</h1>

    <div class="mt-8 flex gap-4">
      <a href="/todo" class="px-4 py-2 bg-blue-500 text-white rounded">
        Open Todo App
      </a>

      <a href="/notes" class="px-4 py-2 bg-green-500 text-white rounded">
        Open Notes App
      </a>
    </div>
    """
  end
end
