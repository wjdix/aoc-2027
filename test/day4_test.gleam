import day4
import gleam/list

pub fn match_test() {
  assert day4.match([day4.Red], [day4.Red])
  assert day4.match([day4.Red], [day4.Unknown])
  assert day4.match([day4.Red], [day4.Unknown, day4.Unknown, day4.Unknown])
}

pub fn min_instruction_test() {
  assert 3
    == day4.min_instructions(
      [day4.Red, day4.Green, day4.Blue]
      |> list.repeat(4)
      |> list.flatten
      |> list.take(10),
    )

  assert 2 == day4.min_instructions([day4.Unknown, day4.Red, day4.Violet])

  assert 5
    == day4.min_instructions([
      day4.Orange,
      day4.Unknown,
      day4.Unknown,
      day4.Violet,
      day4.Unknown,
      day4.Unknown,
      day4.Unknown,
      day4.Yellow,
    ])
}

pub fn line_parse_test() {
  assert [day4.Unknown, day4.Red, day4.Violet] == day4.line_parse("?rv")
}

pub fn part1_test() {
  let input =
    "rgbrgbrgbr
  ?rv
  o??v???y
  ??bg?v??
  ??b?????
  ???"
  assert 16 == day4.part1(input)
}

pub fn part2_test() {
  let input =
    "rro??
  ?g
  ?g???
  ??r?????
  ??g?
  ??
  yy?v?o
  ???v
  b?g??
  ?y??v?or
  ????r?o
  ??
  ?????
  ?r??v?r"
  assert 16 == day4.part2(input)
}
