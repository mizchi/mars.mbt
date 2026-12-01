///|
test "KVNamespace basic operations" {
  let kv = @adapters.KVNamespace::new("MY_KV")
  inspect(kv.name, content="MY_KV")
}

///|
test "D1Database creation" {
  let db = @adapters.D1Database::new("MY_DB")
  inspect(db.name, content="MY_DB")
}

///|
test "R2Bucket creation" {
  let bucket = @adapters.R2Bucket::new("MY_BUCKET")
  inspect(bucket.name, content="MY_BUCKET")
}

///|
test "CloudflareEnv creation" {
  let env = @adapters.CloudflareEnv::new()
  inspect(env.get_var("ANY"), content="None")
  inspect(env.get_kv("ANY") is None, content="true")
  inspect(env.get_d1("ANY") is None, content="true")
  inspect(env.get_r2("ANY") is None, content="true")
}

///|
test "CloudflareEnv with_var" {
  let env = @adapters.CloudflareEnv::new()
    .with_var("API_KEY", "secret")
    .with_var("ENV", "production")
  inspect(
    env.get_var("API_KEY"),
    content=(
      #|Some(secret)
    ),
  )
  inspect(
    env.get_var("ENV"),
    content=(
      #|Some(production)
    ),
  )
  inspect(env.get_var("MISSING"), content="None")
}

///|
test "CloudflareEnv with_kv" {
  let kv = @adapters.KVNamespace::new("CACHE")
  let env = @adapters.CloudflareEnv::new().with_kv("CACHE", kv)
  inspect(env.get_kv("CACHE") is Some(_), content="true")
  inspect(env.get_kv("OTHER") is None, content="true")
}

///|
test "CloudflareEnv with_d1" {
  let db = @adapters.D1Database::new("USERS")
  let env = @adapters.CloudflareEnv::new().with_d1("USERS", db)
  inspect(env.get_d1("USERS") is Some(_), content="true")
  inspect(env.get_d1("OTHER") is None, content="true")
}

///|
test "CloudflareEnv with_r2" {
  let bucket = @adapters.R2Bucket::new("UPLOADS")
  let env = @adapters.CloudflareEnv::new().with_r2("UPLOADS", bucket)
  inspect(env.get_r2("UPLOADS") is Some(_), content="true")
  inspect(env.get_r2("OTHER") is None, content="true")
}

///|
test "CloudflareEnv to_map_env converts vars" {
  let cf_env = @adapters.CloudflareEnv::new()
    .with_var("SECRET", "value123")
    .with_var("MODE", "dev")
  let map_env = cf_env.to_map_env()
  inspect(
    map_env.get_var("SECRET"),
    content=(
      #|Some(value123)
    ),
  )
  inspect(
    map_env.get_var("MODE"),
    content=(
      #|Some(dev)
    ),
  )
}

///|
test "CloudflareEnv to_map_env includes bindings info" {
  let cf_env = @adapters.CloudflareEnv::new()
    .with_kv("CACHE", @adapters.KVNamespace::new("CACHE"))
    .with_d1("DB", @adapters.D1Database::new("DB"))
    .with_r2("BUCKET", @adapters.R2Bucket::new("BUCKET"))
  let map_env = cf_env.to_map_env()
  inspect(
    map_env.get_binding("kv:CACHE"),
    content=(
      #|Some(String(KVNamespace))
    ),
  )
  inspect(
    map_env.get_binding("d1:DB"),
    content=(
      #|Some(String(D1Database))
    ),
  )
  inspect(
    map_env.get_binding("r2:BUCKET"),
    content=(
      #|Some(String(R2Bucket))
    ),
  )
}

///|
test "CloudflareEnv chained builder pattern" {
  let env = @adapters.CloudflareEnv::new()
    .with_var("KEY", "value")
    .with_kv("KV", @adapters.KVNamespace::new("KV"))
    .with_d1("D1", @adapters.D1Database::new("D1"))
    .with_r2("R2", @adapters.R2Bucket::new("R2"))
  inspect(
    env.get_var("KEY"),
    content=(
      #|Some(value)
    ),
  )
  inspect(env.get_kv("KV") is Some(_), content="true")
  inspect(env.get_d1("D1") is Some(_), content="true")
  inspect(env.get_r2("R2") is Some(_), content="true")
}
