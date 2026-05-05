defmodule TodoApp.Todos do
  alias TodoApp.Repo
  alias TodoApp.Todos.Todo

  def list_todos do
    Repo.all(Todo)
  end

  def create_todo(attrs) do
    %Todo{}
    |> Todo.changeset(attrs)
    |> Repo.insert()
  end

  def get_todo!(id), do: Repo.get!(Todo, id)

  def update_todo(todo, attrs) do
    todo
    |> Todo.changeset(attrs)
    |> Repo.update()
  end

  def delete_todo(todo) do
    Repo.delete(todo)
  end
end
