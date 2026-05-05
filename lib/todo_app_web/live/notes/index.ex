defmodule TodoAppWeb.Notes.Index do
  use TodoAppWeb, :live_view

  alias TodoApp.Notes

  def mount(_params, _session, socket) do
    notes = Notes.list_notes()

    {:ok,
     socket
     |> assign(:notes, notes)
     |> assign(:changeset, Notes.change_note(%Notes.Note{}))
     |> assign(:search, "")}
  end

  # ADD NOTE
  def handle_event("add", %{"note" => note_params}, socket) do
    case Notes.create_note(note_params) do
      {:ok, _note} ->
        {:noreply,
         socket
         |> assign(:notes, Notes.list_notes())
         |> assign(:changeset, Notes.change_note(%Notes.Note{}))}

      {:error, changeset} ->
        {:noreply, assign(socket, :changeset, changeset)}
    end
  end

  # DELETE NOTE
  def handle_event("delete", %{"id" => id}, socket) do
    note = Notes.get_note!(id)
    {:ok, _} = Notes.delete_note(note)

    {:noreply, assign(socket, :notes, Notes.list_notes())}
  end

  # SEARCH
  def handle_event("search", %{"search" => term}, socket) do
    notes = Notes.search_notes(term)
    {:noreply, assign(socket, :notes, notes)}
  end
end
