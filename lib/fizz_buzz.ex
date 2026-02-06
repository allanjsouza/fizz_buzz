defmodule FizzBuzz do
  @moduledoc """
  Documentation for `FizzBuzz`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> FizzBuzz.hello()
      :world

  """
  def hello do
    :world
  end

  def build_list(filename) do
    filename
    |> File.read()
    |> handle_file_read()
  end

  defp handle_file_read({:ok, result}) do
    result
    |> String.split(",")
    |> Enum.map(&convert_and_evaluate/1)
    |> then(&{:ok, &1})
  end

  defp handle_file_read({:error, reason}),
    do: {:error, "There was an error reading the file: #{reason}"}

  defp convert_and_evaluate(element) do
    element
    |> Integer.parse()
    |> evaluate()
  end

  defp evaluate({number, _remainder}) do
    cond do
      rem(number, 15) == 0 -> "FizzBuzz"
      rem(number, 5) == 0 -> "Buzz"
      rem(number, 3) == 0 -> "Fizz"
      true -> number
    end
  end

  defp evaluate(:error), do: :error
end
