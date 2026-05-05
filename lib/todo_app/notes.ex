defmodule TodoApp.Notes do
  import Ecto.Query, warn: false
  alias TodoApp.Repo
  alias TodoApp.Notes.Note

  def list_notes do
    Repo.all(Note)
  end

  def get_note!(id), do: Repo.get!(Note, id)

  def create_note(attrs \\ %{}) do
    %Note{}
    |> Note.changeset(attrs)
    |> Repo.insert()
  end

  def delete_note(%Note{} = note) do
    Repo.delete(note)
  end

  def search_notes(term) do
    from(n in Note,
      where: ilike(n.title, ^"%#{term}%")
    )
    |> Repo.all()
  end

  def change_note(%Note{} = note, attrs \\ %{}) do
    Note.changeset(note, attrs)
  end
end
