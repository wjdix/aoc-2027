import gleam/dynamic
import gleam/dynamic/decode
import gleam/result
import gleam/string
import gleam/yielder

@external(erlang, "io", "get_line")
fn erl_get_line(prompt: String) -> dynamic.Dynamic

fn read_line() -> Result(String, Nil) {
  // get_line returns a string, or the atom `eof` at end of input
  decode.run(erl_get_line(""), decode.string)
  |> result.replace_error(Nil)
}

/// Read all of stdin into a single string, keeping newlines.
pub fn read_stdin() -> String {
  yielder.repeatedly(read_line)
  |> yielder.take_while(result.is_ok)
  |> yielder.map(fn(r) {
    let assert Ok(line) = r
    line
  })
  |> yielder.to_list
  |> string.concat
}
