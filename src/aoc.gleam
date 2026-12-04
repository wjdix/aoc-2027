import aoc/input
import argv
import day1
import day2
import day3
import day4
import gleam/int
import gleam/io

/// Usage: gleam run -- <day> <part> < input.txt
pub fn main() -> Nil {
  case argv.load().arguments {
    [day, part] ->
      case solver(day, part) {
        Ok(solve) -> input.read_stdin() |> solve |> int.to_string |> io.println
        Error(message) -> io.println_error(message)
      }
    _ -> io.println_error("usage: gleam run -- <day> <part> < input.txt")
  }
}

fn solver(day: String, part: String) -> Result(fn(String) -> Int, String) {
  case day, part {
    "1", "1" -> Ok(day1.part1)
    "1", "2" -> Ok(day1.part2)
    "2", "1" -> Ok(day2.part1)
    "2", "2" -> Ok(day2.part2)
    "3", "1" -> Ok(day3.part1)
    "3", "2" -> Ok(day3.part2)
    "4", "1" -> Ok(day4.part1)
    "4", "2" -> Ok(day4.part2)
    _, _ -> Error("no solution for day " <> day <> " part " <> part)
  }
}
