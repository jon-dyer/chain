import gleam/io
import gleam/list

pub type Chain(a) {
  // todo - don't use list internally
  Building(List(a))
  Consuming(List(a))
  Empty
}

pub type ChainError {
  CannotAddToConsuming
}

pub fn add(chain: Chain(a), item: a) -> Result(Chain(a), ChainError) { 
  case chain {
    Empty -> Ok(Building([item]))
    Building(b) ->  Ok(Building(list.prepend(b,item)))
    Consuming(_) -> Error(CannotAddToConsuming)
  }
}

pub fn main() -> Nil {
  io.println("Hello from chain!")
}
