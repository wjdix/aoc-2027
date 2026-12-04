import gleam/int
import gleam/list
import gleam/string

pub type Color {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
  Unknown
}

pub fn match(instructions: List(Color), target: List(Color)) -> Bool {
  let repeats = 1 + list.length(target) / list.length(instructions)
  instructions
  |> list.repeat(repeats)
  |> list.flatten
  |> list.take(list.length(target))
  |> inner_match(target)
}

fn inner_match(instructions: List(Color), target: List(Color)) -> Bool {
  case instructions, target {
    [_i, ..instructions], [Unknown, ..target] ->
      inner_match(instructions, target)
    [i, ..instructions], [j, ..target] if i == j ->
      inner_match(instructions, target)
    _, [] -> True
    _, _ -> False
  }
}

pub type CandidateFinder {
  CandidateFinder(
    full_target: List(Color),
    maybes: List(List(Color)),
    finished: List(List(Color)),
  )
}

fn parse_grapheme(grapheme: String) -> Result(Color, Nil) {
  case grapheme {
    "r" -> Ok(Red)
    "o" -> Ok(Orange)
    "y" -> Ok(Yellow)
    "g" -> Ok(Green)
    "b" -> Ok(Blue)
    "v" -> Ok(Violet)
    "?" -> Ok(Unknown)
    _ -> Error(Nil)
  }
}

fn coverable(colors: List(Color)) -> Bool {
  let color_count =
    colors
    |> list.filter(fn(color) { color != Unknown })
    |> list.unique
    |> list.length

  color_count <= 1
}

fn segment_coverable(segments: List(List(Color))) -> Bool {
  segments
  |> list.transpose
  |> list.all(coverable)
}

pub fn line_parse(line: String) {
  line
  |> string.to_graphemes
  |> list.filter_map(parse_grapheme)
}

fn coverable_by_length(target: List(Color), n: Int) -> Bool {
  target |> list.sized_chunk(n) |> segment_coverable
}

pub fn min_instructions(target: List(Color)) -> Int {
  inner_min_instructions(target, 1)
}

fn inner_min_instructions(target: List(Color), n: Int) -> Int {
  case n >= target |> list.length {
    True -> n
    False -> {
      case coverable_by_length(target, n) {
        True -> n
        _ -> inner_min_instructions(target, n + 1)
      }
    }
  }
}

pub fn part1(input: String) {
  input
  |> string.split("\n")
  |> list.map(string.trim)
  |> list.map(line_parse)
  |> list.map(min_instructions)
  |> int.sum
}

pub fn part2(input: String) {
  input |> string.replace("\n", "") |> line_parse |> min_instructions
}
