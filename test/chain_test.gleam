import chain
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

// gleeunit test functions end in `_test`
pub fn hello_world_test() {
  1 |> should.equal(1)
}

pub fn can_build_a_chain_test() {
  let subject = chain.Empty
  let result = subject |> chain.add("fish")
  result |> should.equal(Ok(chain.Building("fish", chain.Empty)))
}

pub fn can_pop_a_consuming_test() {
  let subject = chain.Consuming("fish", chain.Empty)
  let result = chain.pop(subject)
  result |> should.equal(Ok(#("fish", chain.Empty)))
}

pub fn cannot_pop_empty_test() {
  let subject = chain.Empty
  let result = chain.pop(subject)
  result |> should.equal(Error(chain.PopEmpty))
}

pub fn can_finalize_building_chain_test() {
  let subject = chain.Building("fish", chain.Empty)
  let result = chain.build(subject)
  result |> should.equal(chain.Consuming("fish", chain.Empty))
}

pub fn finalizing_non_building_is_identity_test() {
  chain.Consuming("fish", chain.Empty)
  |> should.equal(chain.Consuming("fish", chain.Empty))

  chain.Empty |> should.equal(chain.Empty)
}
