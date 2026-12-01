defmodule Day01 do

  def part1(input)do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.trim/1)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.into([])
    |> Enum.sort_by(fn {_k, v} -> v end, :desc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, acc -> k * acc end)
  end

  def part2(input)do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.trim/1)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.into([])
    |> Enum.sort_by(fn {_k, v} -> v end, :asc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, acc -> k * acc end)
  end

end

ExUnit.start()

defmodule Day01.Test do
  use ExUnit.Case

  test "part 1 examples" do

    input = """
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
    """

    assert Day01.part1(input) == 186276

  end

  test "part1" do
    Day01.part1(File.read!("input.txt")) |> IO.inspect(label: "part1: ")
  end

  test "part2" do
    Day01.part2(File.read!("input.txt")) |> IO.inspect(label: "part2: ")
  end

end
