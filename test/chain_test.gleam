import chain
import gleam/result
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

pub fn empty_head_test() {
  chain.head(chain.Empty) |> should.be_error
}

pub fn can_inspect_building_head_test() {
  let subject = chain.Building("top", chain.Empty)
  chain.head(subject) |> should.equal(Ok("top"))
}

pub fn can_inspect_consuming_head_test() {
  let subject = chain.Consuming("top", chain.Empty)
  chain.head(subject) |> should.equal(Ok("top"))
}

pub fn drains_correctly_after_build_test() {
  let subject =
    chain.Empty
    |> chain.add("fish")
    |> result.map(fn(x) { x |> chain.add("top") })
    |> result.flatten

  case subject {
    Ok(s) -> {
      let built = s |> chain.build()
      let #(top, rest) =
        { built |> chain.pop() } |> result.unwrap(#("fail", chain.Empty))
      top |> should.equal("top")
      let #(next, rest) =
        { rest |> chain.pop() } |> result.unwrap(#("fail", chain.Empty))
      next |> should.equal("fish")
      rest |> should.equal(chain.Empty)
    }
    Error(_) -> should.fail()
  }
  // result |> should.equal(chain.Consuming("fish", chain.Empty))
}
