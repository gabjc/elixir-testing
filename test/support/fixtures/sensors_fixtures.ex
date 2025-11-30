defmodule Myapp.SensorsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Myapp.Sensors` context.
  """

  @doc """
  Generate a sensor.
  """
  def sensor_fixture(attrs \\ %{}) do
    {:ok, sensor} =
      attrs
      |> Enum.into(%{
        humidity: 120.5,
        sensor: "some sensor",
        temperature: 120.5
      })
      |> Myapp.Sensors.create_sensor()

    sensor
  end
end
