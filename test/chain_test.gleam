import gleeunit
import gleeunit/should
import chain

pub fn main() -> Nil {
  gleeunit.main()
}

// gleeunit test functions end in `_test`
pub fn hello_world_test() {
  1 |> should.equal(1)
}

pub fn can_build_a_chain_test() {
  let subject = chain.Empty
  let result = chain.add(subject, "fish")
  result |> should.equal(Ok(chain.Building(["fish"])))
}
