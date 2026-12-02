import day1
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

fn input() {
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"
}

// gleeunit test functions end in `_test`
pub fn day1_part1_test() {
  assert 186276 == day1.part1(input())
}

pub fn day1_part2_test() {
  assert 193050 == day1.part2(input())
}
