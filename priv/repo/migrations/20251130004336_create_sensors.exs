defmodule Myapp.Repo.Migrations.CreateSensors do
  use Ecto.Migration

  def change do
    create table(:sensors, primary_key: false) do
      add(:id, :uuid, primary_key: true)
      add(:sensor, :string)
      add(:temperature, :float)
      add(:humidity, :float)
      timestamps()
    end

    # if we wanted to make every sensor unique
    # create(unique_index(:sensors, [:sensor], name: :index_for_duplicate_quotes))
  end
end
