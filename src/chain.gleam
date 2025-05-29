import gleam/io
import gleam/list

pub type Chain(a) {
  // todo - don't use list internally
  Building(List(a))
  Consuming(List(a))
  Empty
}

pub type ChainError {
  AddingToDrain
  PopEmpty
  PopBuilding
  RefactorMe
}

pub fn add(chain: Chain(a), item: a) -> Result(Chain(a), ChainError) {
  case chain {
    Empty -> Ok(Building([item]))
    Building(b) -> Ok(Building(b |> list.prepend(item)))
    Consuming(_) -> Error(AddingToDrain)
  }
}

pub fn pop(chain: Chain(a)) -> Result(#(a, Chain(a)), ChainError) {
  case chain {
    Empty -> Error(PopEmpty)
    Consuming([val]) -> Ok(#(val, Empty))
    Consuming([head, ..rest]) -> Ok(#(head, Consuming(rest)))
    Consuming([]) -> Error(RefactorMe)
    Building(_) -> Error(PopBuilding)
  }
}

pub fn main() -> Nil {
  io.println("Hello from chain!")
}
