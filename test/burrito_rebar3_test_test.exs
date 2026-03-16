defmodule BurritoRebar3TestTest do
  use ExUnit.Case
  doctest BurritoRebar3Test

  test "greets the world" do
    assert BurritoRebar3Test.hello() == :world
  end
end
