defmodule TodoApp.Notes.Storage do
  @file_path "notes.db"

  def save(notes) do
    binary = :erlang.term_to_binary(notes)
    File.write(@file_path, binary)
  end

  def load do
    case File.read(@file_path) do
      {:ok, binary} ->
        :erlang.binary_to_term(binary)

      {:error, _} ->
        []
    end
  end
end
