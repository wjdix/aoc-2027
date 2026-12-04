import day3
import gleam/set

pub fn count_squares_test() {
  assert 0 == day3.count_squares([])
  assert 1
    == day3.count_squares([
      day3.Point(0, 0),
      day3.Point(2, 0),
      day3.Point(0, 2),
      day3.Point(2, 2),
    ])
  assert 1
    == day3.count_squares([
      day3.Point(1, 0),
      day3.Point(4, 0),
      day3.Point(1, 3),
      day3.Point(4, 3),
    ])
  assert 5
    == day3.count_squares([
      day3.Point(0, 0),
      day3.Point(2, 0),
      day3.Point(4, 0),
      day3.Point(0, 2),
      day3.Point(2, 2),
      day3.Point(4, 2),
      day3.Point(0, 4),
      day3.Point(2, 4),
      day3.Point(4, 4),
    ])
}

pub fn count_squares_by_vectors_test() {
  assert 0 == day3.count_squares_by_vectors([] |> set.from_list)
  assert 1
    == day3.count_squares_by_vectors(
      [day3.Point(0, 0), day3.Point(2, 0), day3.Point(0, 2), day3.Point(2, 2)]
      |> set.from_list,
    )
  assert 1
    == day3.count_squares_by_vectors(
      [day3.Point(1, 0), day3.Point(4, 0), day3.Point(1, 3), day3.Point(4, 3)]
      |> set.from_list,
    )
  assert 6
    == day3.count_squares_by_vectors(
      [
        day3.Point(0, 0),
        day3.Point(2, 0),
        day3.Point(4, 0),
        day3.Point(0, 2),
        day3.Point(2, 2),
        day3.Point(4, 2),
        day3.Point(0, 4),
        day3.Point(2, 4),
        day3.Point(4, 4),
      ]
      |> set.from_list,
    )
}

pub fn part1_test() {
  let input1 =
    "#...#
.....
.....
.....
#...#"

  let input2 =
    ".#..#
.....
.....
.#..#
....."

  let input3 =
    "#..#
.##.
.##.
#..#"

  let input4 =
    "#.#.#
.....
#.#.#
.....
#.#.#"

  let input5 =
    "#####
#####
#####
#####
#####"

  assert 1 == day3.part1(input1)
  assert 1 == day3.part1(input2)
  assert 2 == day3.part1(input3)
  assert 5 == day3.part1(input4)
  assert 30 == day3.part1(input5)
}

pub fn part2_test() {
  let input1 =
    "..#....
  ....#..
  .#....#
  ...#...
  #....#.
  ..#....
  ....#.."
  let input2 =
    "#######
  #######
  #######
  #######
  #######
  #######
  #######"
  assert 6 == day3.part2(input1)
  assert 196 == day3.part2(input2)
}
