defmodule Nimble.RollResult do
  @type t :: %__MODULE__{
          dice: integer(),
          count: integer(),
          rolls: list(integer()),
          sum: integer(),
          mod: integer()
        }
  defstruct dice: nil, count: nil, rolls: nil, sum: nil, mod: nil
end
