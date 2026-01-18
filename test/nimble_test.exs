defmodule NimbleTest do
  use ExUnit.Case
  doctest Nimble

  test "greets the world" do
    assert Nimble.hello() == :world
  end
end
