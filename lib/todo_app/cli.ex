defmodule TodoApp.CLI do
  alias TodoApp.Notes.Manager

  def start do
    IO.puts("📒 Notes Manager CLI")
    menu()
  end

  def menu do
    IO.puts("""
    1. Add Note
    2. List Notes
    3. Delete Note
    4. Search Note
    5. Exit
    """)

    choice = IO.gets("Choose option: ") |> String.trim()

    handle_choice(choice)
  end

  def handle_choice("1") do
    title = IO.gets("Title: ") |> String.trim()
    content = IO.gets("Content: ") |> String.trim()

    Manager.add_note(%{
      "title" => title,
      "content" => content
    })

    IO.puts("✅ Note added")

    menu()
  end

  def handle_choice("2") do
    notes = Manager.list_notes()

    Enum.each(notes, fn note ->
      IO.puts("#{note.id}: #{note.title} - #{note.content}")
    end)

    menu()
  end

  def handle_choice("3") do
    id =
      IO.gets("Enter ID: ")
      |> String.trim()
      |> String.to_integer()

    Manager.delete_note(id)
    IO.puts("🗑️ Deleted")

    menu()
  end

  def handle_choice("4") do
    keyword = IO.gets("Search: ") |> String.trim()

    results = Manager.search_note(keyword)

    Enum.each(results, fn note ->
      IO.puts("#{note.id}: #{note.title}")
    end)

    menu()
  end

  def handle_choice("5") do
    IO.puts("👋 Bye!")
  end

  def handle_choice(_) do
    IO.puts("❌ Invalid option")
    menu()
  end
end
