import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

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
