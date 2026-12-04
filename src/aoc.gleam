import argv
import day1
import day2
import day3
import day4
import gleam/int
import gleam/io
import simplinput

/// Usage: gleam run -- <day> <part> < input.txt
pub fn main() -> Nil {
  case argv.load().arguments {
    [day, part] ->
      case solver(day, part) {
        Ok(solve) ->
          case simplinput.read() {
            Ok(input) -> input |> solve |> int.to_string |> io.println
            Error(error) -> io.println_error(describe_input_error(error))
          }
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

fn describe_input_error(error: simplinput.InputError) -> String {
  case error {
    simplinput.Eof -> "no input on stdin"
    simplinput.NotUtf8 -> "stdin is not valid UTF-8"
    simplinput.ReadError(reason) -> "failed to read stdin: " <> reason
  }
}
