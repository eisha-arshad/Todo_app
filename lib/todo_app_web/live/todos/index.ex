defmodule TodoAppWeb.Todos.Index do

  use TodoAppWeb, :live_view

  alias TodoApp.Todos

  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       todos: Todos.list_todos(),
       title: ""
     )}
  end

  def handle_event("save", %{"title" => title}, socket) do
    Todos.create_todo(%{title: title})

    {:noreply,
     assign(socket,
       todos: Todos.list_todos(),
       title: ""
     )}
  end

  def handle_event("delete", %{"id" => id}, socket) do
    todo = Todos.get_todo!(id)
    Todos.delete_todo(todo)

    {:noreply, assign(socket, todos: Todos.list_todos())}
  end

  def handle_event("toggle", %{"id" => id}, socket) do
    todo = Todos.get_todo!(id)

    Todos.update_todo(todo, %{completed: !todo.completed})

    {:noreply, assign(socket, todos: Todos.list_todos())}
  end
end
