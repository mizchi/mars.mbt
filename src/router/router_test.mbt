///|
test "Method::to_string" {
  inspect(@router.Method::Get.to_string(), content="GET")
  inspect(@router.Method::Post.to_string(), content="POST")
  inspect(@router.Method::Query.to_string(), content="QUERY")
  inspect(@router.Method::All.to_string(), content="ALL")
}

///|
test "Method::from_string" {
  inspect(@router.Method::from_string("GET"), content="Some(GET)")
  inspect(@router.Method::from_string("POST"), content="Some(POST)")
  inspect(@router.Method::from_string("QUERY"), content="Some(QUERY)")
  inspect(@router.Method::from_string("INVALID"), content="None")
}

///|
test "Params basic operations" {
  let params = @router.Params::new()
  assert_true(params.is_empty())
  params.set("id", "123")
  assert_false(params.is_empty())
  inspect(
    params.get("id"),
    content=(
      #|Some(123)
    ),
  )
  inspect(params.get("unknown"), content="None")
}

///|
test "MatchResult::empty" {
  let result : @router.MatchResult[Int32] = @router.MatchResult::empty()
  assert_true(result.is_empty())
}
