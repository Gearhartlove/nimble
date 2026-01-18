defmodule Nimble.RollResult do
  @type t :: %__MODULE__{
          dice: integer(),
          count: integer(),
          rolls: list(integer()),
          sum: integer()
        }
  defstruct dice: nil, count: nil, rolls: nil, sum: nil
end
