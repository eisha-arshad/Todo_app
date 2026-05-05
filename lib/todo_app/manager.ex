defmodule TodoApp.Notes.Manager do
  import Ecto.Query, warn: false

  alias TodoApp.Repo
  alias TodoApp.Notes.Note

  # LIST ALL NOTES
  def list_notes do
    Repo.all(Note)
  end

  # ADD NOTE
  def add_note(attrs) do
    %Note{}
    |> Note.changeset(attrs)
    |> Repo.insert()
  end

  # DELETE NOTE
  def delete_note(id) do
    note = Repo.get(Note, id)

    case note do
      nil ->
        {:error, :not_found}

      note ->
        Repo.delete(note)
    end
  end

  # SEARCH NOTE
  def search_note(keyword) do
    from(n in Note,
      where: ilike(n.title, ^"%#{keyword}%")
    )
    |> Repo.all()
  end
end
