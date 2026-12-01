///|
/// Re-export cabi_realloc for wasm linking
pub fn cabi_realloc(
  old_ptr : Int32,
  old_size : Int32,
  align : Int32,
  new_size : Int32,
) -> Int32 {
  @cabi.cabi_realloc(old_ptr, old_size, align, new_size)
}

///|
pub fn wasmExportRun() -> Int32 {
  let result = run()
  match result {
    Ok(_) => 0
    Err(_) => 1
  }
}

///|
fn main {
  ()
}
