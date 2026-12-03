# Advent of Code 2027

One Gleam project; each day lives in `src/dayN.gleam` and exposes `part1` and `part2`.

```sh
gleam run -- <day> <part> < input.txt   # e.g. gleam run -- 1 2 < inputs/day1.txt
gleam test                              # run all days' tests
```

## Adding a day

1. Create `src/dayN.gleam` with `pub fn part1(input: String) -> Int` and `part2`.
2. Add `test/dayN_test.gleam`.
3. Register both parts in `solver` in `src/aoc.gleam`.
