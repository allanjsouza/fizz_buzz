defmodule FizzBuzzTest do
  @moduledoc false

  use ExUnit.Case
  doctest FizzBuzz

  test "greets the world" do
    assert FizzBuzz.hello() == :world
  end

  describe "build_list/1" do
    test "when valid file is provided, returns FizzBuzz converted list" do
      expected = {:ok, [1, 2, "Fizz", 4, "Buzz", :error, "Buzz", "FizzBuzz", "Buzz"]}

      assert FizzBuzz.build_list("numbers.txt") == expected
    end

    test "when file does not exists, returns error" do
      expected = {:error, "There was an error reading the file: enoent"}

      assert FizzBuzz.build_list("miss.txt") == expected
    end
  end
end
