import gleam/io

pub type Chain(a) {
  Building(a, Chain(a))
  Consuming(a, Chain(a))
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
    Empty -> Ok(Building(item, Empty))
    Building(_, _) -> Ok(Building(item, chain))
    Consuming(_, _) -> Error(AddingToDrain)
  }
}

pub fn build(chain: Chain(a)) -> Chain(a) {
  case chain {
    Building(a, rest) -> Consuming(a, rest)
    a -> a
  }
}

pub fn head(chain: Chain(a)) -> Result(a, ChainError) {
  case chain {
    Empty -> Error(PopEmpty)
    Consuming(head, _) -> Ok(head)
    Building(head, _) -> Ok(head)
  }
}

pub fn pop(chain: Chain(a)) -> Result(#(a, Chain(a)), ChainError) {
  case chain {
    Empty -> Error(PopEmpty)
    Consuming(head, Empty) -> Ok(#(head, Empty))
    Consuming(head, rest) -> Ok(#(head, rest))
    Building(_, _) -> Error(PopBuilding)
  }
}

pub fn main() -> Nil {
  io.println("Hello from chain!")
}
