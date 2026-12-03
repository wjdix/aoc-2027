import gleam/int
import gleam/result
import gleam/list
import gleam/string

pub type Waterer {
  Waterer(current: Int, distance: Int)
}

fn instructions(input: String) {
  input
  |> string.trim
  |> string.split("")
  |> list.try_map(instruction)
}

pub fn part1(input: String) -> Int {
  instructions(input)
  |> result.map(fn(instructions) {
    instructions
    |> list.fold(Waterer(0, 0), fn (w, instruction) {
      Waterer(instruction, w.distance + mod_6_distance(w.current, instruction))
    })
  })
  |> result.map(fn(w) { w.distance} )
  |> result.unwrap(-1)
}

pub fn part2(input: String) -> Int {
  let to_reorder = instructions(input)
  let start = Waterer(0, 0)
  case to_reorder {
    Ok(instructions) -> run_it(start, instructions).distance
    _ -> -1
  }
}

fn run_it(w: Waterer, instructions: List(Int)) -> Waterer {
  case instructions {
    [] -> w
    _ -> {
      let #(w, instructions) = next(#(w, instructions))
      run_it(w, instructions)
    }
  }

}


fn next(state: #(Waterer, List(Int))) -> #(Waterer, List(Int)) {
  let #(waterer, instructions) = state
  let sorted = list.sort(instructions, fn(a, b) {
    int.compare(mod_6_distance(waterer.current, b), mod_6_distance(waterer.current, a))
  })
  case sorted {
    [] -> state
    [next] -> #(Waterer(next, waterer.distance + mod_6_distance(waterer.current, next)), [])
    [next, ..rest] -> #(Waterer(next, waterer.distance + mod_6_distance(waterer.current, next)), rest)
  }
}

fn instruction(c: String) -> Result(Int, String) {
  case c {
    "r" -> Ok(0)
    "o" -> Ok(1)
    "y" -> Ok(2)
    "g" -> Ok(3)
    "b" -> Ok(4)
    "v" -> Ok(5)
    _ -> Error("no good")
  }
}

pub fn mod_6_distance(from: Int, to: Int) -> Int {
  case from < to  {
    True -> to - from
    False -> to + 6 - from
  }
}
