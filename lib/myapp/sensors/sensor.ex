defmodule Myapp.Sensors.Sensor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sensors" do
    field :sensor, :string
    field :temperature, :float
    field :humidity, :float

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(sensor, attrs) do
    sensor
    |> cast(attrs, [:sensor, :temperature, :humidity])
    |> validate_required([:sensor, :temperature, :humidity])
  end
end
