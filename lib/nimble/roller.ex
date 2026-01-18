defmodule Nimble.Roller do
  alias Nimble.RollResult
  @dice_delimeter "d"

  @doc """
  ## Purpose & Behaviour: 
  Rolls one or more dice of a specific kind

  ## Parameters:
  - `amount` - An amount of dice to roll in the format `<amount>d<dice>`

  ## Returns:
  `integer` - the sum of the dice's rolled 

  ## Examples:

    iex> rr = Nimble.Roller.roll!("1d20")
    iex> rr.sum <= 20 and rr.sum >= 1
    true
    iex> rr.dice
    20
    iex> rr.count
    1
    iex> [r] = rr.rolls
    iex> r <= 20 and r > 1
    true
    iex> rr.mod
    0

    iex> mod = 7
    iex> rr = Nimble.Roller.roll!("1d20", mod: mod)
    iex> [r] = rr.rolls
    iex> rr.sum == r + mod
    true

    iex> mod = -7
    iex> rr = Nimble.Roller.roll!("1d20", mod: mod)
    iex> [r] = rr.rolls
    iex> rr.sum == r + mod
    true

    iex> [rr1, rr2] = Nimble.Roller.roll!(["1d20", "1d20"])
    iex> rr1.sum <= 20 and rr1.sum >= 1
    true
    iex> rr2.sum <= 20 and rr2.sum >= 1
    true

    iex> rr = Nimble.Roller.roll!(1, 20, [])
    iex> rr.sum <= 20 and rr.sum >= 1
    true
  """
  def roll!(amount, opts \\ [])

  @spec roll!(String.t(), keyword()) :: RollResult.t()
  def roll!(amount, opts) when is_binary(amount) do
    {count, dice} =
      amount
      |> String.split(@dice_delimeter)
      |> then(fn [amount, dice] ->
        {
          String.to_integer(amount),
          String.to_integer(dice)
        }
      end)

    roll!(count, dice, opts)
  end

  @spec roll!(list(), keyword()) :: RollResult.t()
  def roll!(amount, opts) when is_list(amount) do
    amount
    |> Enum.map(&roll!(&1, opts))
  end

  @spec roll!(integer(), integer(), keyword()) :: RollResult.t()
  def roll!(count, dice, opts) do
    1..count
    |> Enum.reduce(
      [],
      fn _, acc ->
        roll = Enum.random(1..dice)
        [roll | acc]
      end
    )
    |> then(fn rolls ->
      mod = (opts || []) |> Keyword.get(:mod, 0)
      sum = rolls |> Enum.sum() |> Kernel.+(mod)
      %RollResult{rolls: rolls, dice: dice, count: count, sum: sum, mod: mod}
    end)
  end
end
