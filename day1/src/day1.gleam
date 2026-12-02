import gleam/dict
import gleam/dynamic
import gleam/dynamic/decode
import gleam/int
import gleam/list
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

fn read_lines() -> yielder.Yielder(String) {
  yielder.repeatedly(read_line)
  |> yielder.take_while(result.is_ok)
  |> yielder.map(fn(r) {
    let assert Ok(line) = r
    line
  })
}

fn count_em(input: String) {
  string.split(input, "\n")
  |> list.map(fn(line) { int.parse(line) })
  |> result.values
  |> list.group(fn(x) { x })
  |> dict.to_list
  |> list.map(fn(x) {
    let #(elem, list) = x
    #(elem, list.length(list))
  })
  |> list.sort(fn(x, y) {
    let #(_x, x_count) = x
    let #(_y, y_count) = y
    int.compare(x_count, y_count)
  })
}

fn three_most_common(input: String) -> List(Int) {
  count_em(input)
  |> list.reverse
  |> list.take(3)
  |> list.map(fn(x) {
    let #(x, _y) = x
    x
  })
}

fn three_least_common(input: String) {
  count_em(input)
  |> list.take(3)
  |> list.map(fn(x) {
    let #(x, _y) = x
    x
  })
}

pub fn part1(input: String) -> Int {
  three_most_common(input)
  |> int.product
}

pub fn part2(input: String) -> Int {
  three_least_common(input)
  |> int.product
}

pub fn main() -> Nil {
  read_lines()
  |> yielder.to_list
  |> string.concat
  |> part2
  |> echo
  Nil
}
