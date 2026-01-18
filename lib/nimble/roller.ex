defmodule Nimble.Roller do
  @dice_delimeter "d"

  @doc """
  ## Purpose & Behaviour: 
  Rolls one or more dice of a specific kind

  ## Parameters:
  - `amount` - An amount of dice to roll in the format `<amount>d<dice>`

  ## Returns:
  `integer` - the sum of the dice's rolled 

  ## Examples:

    iex> amount = Nimble.Roller.roll("1d20")
    iex> amount <= 20 and amount >= 1
    true

    iex> amount = Nimble.Roller.roll(["1d20", "1d20"])
    iex> amount <= 40 and amount >= 1
    true

    iex> amount = Nimble.Roller.roll(1, 20)
    iex> amount <= 20 and amount >= 1
    true
  """
  @spec roll(String.t()) :: integer()
  def roll(amount) when is_binary(amount) do
    {count, dice} =
      amount
      |> String.split(@dice_delimeter)
      |> then(fn [amount, dice] ->
        {
          String.to_integer(amount),
          String.to_integer(dice)
        }
      end)

    roll(count, dice)
  end

  @spec roll(list()) :: integer()
  def roll(amount) when is_list(amount) do
    amount
    |> Enum.map(&roll/1)
    |> resolve()
  end

  @spec roll(integer(), integer()) :: integer()
  def roll(count, dice) do
    1..count
    |> Enum.map(fn _ ->
      1..dice
      |> Enum.random()
    end)
    |> resolve()
  end

  @spec roll(list(integer())) :: integer()
  def resolve(rolls) do
    rolls
    |> Enum.sum()
  end
end
