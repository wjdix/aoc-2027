import day2

pub fn day2_part1_test() {
  assert 11 == day2.part1("roygbv")
  assert 30 == day2.part1("vbgyor")
  assert 35 == day2.part1("vvvvvv")
}

pub fn day2_part2_test() {
  assert 33 == day2.part2("vrvbvg")
  assert 55 == day2.part2("groovyyoyo")
  assert 103 == day2.part2("roygbvroygbvroygbv")
}

pub fn mod6_distance_test() {
  assert 1 == day2.mod_6_distance(0, 1)
  assert 6 == day2.mod_6_distance(0, 0)
}
