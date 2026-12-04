import gleam/function
import gleam/int
import gleam/list
import gleam/order
import gleam/set
import gleam/string

pub type Point {
  Point(x: Int, y: Int)
}

pub type Vector {
  Vector(x: Int, y: Int)
}

fn vector_from_points(p1: Point, p2: Point) {
  Vector(x: p2.x - p1.x, y: p2.y - p1.y)
}

fn add_vector(p: Point, v: Vector) -> Point {
  Point(x: p.x + v.x, y: p.y + v.y)
}

fn add_vectors(v1: Vector, v2: Vector) -> Vector {
  Vector(x: v1.x + v2.x, y: v1.y + v2.y)
}

fn rotate_90_clockwise(v: Vector) -> Vector {
  Vector(x: v.y, y: -v.x)
}

fn rotate_90_counterclockwise(v: Vector) -> Vector {
  Vector(x: -v.y, y: v.x)
}

fn clockwise_vectors(v: Vector) -> List(Vector) {
  let v1 = rotate_90_clockwise(v)
  let v2 = add_vectors(v1, rotate_90_clockwise(v1))
  [v1, v2]
}

fn counterclockwise_vectors(v: Vector) -> List(Vector) {
  let v1 = rotate_90_counterclockwise(v)
  let v2 = add_vectors(v1, rotate_90_counterclockwise(v1))
  [v1, v2]
}

pub type Square {
  Square(points: List(Point))
}

fn make_square(points: List(Point)) {
  Square(points: points |> list.sort(point_compare))
}

pub type MaybeSquare {
  MaybeSquare(points: List(Point))
}

fn point_compare(point_a: Point, point_b: Point) -> order.Order {
  case point_a.y == point_b.y {
    True -> int.compare(point_a.x, point_b.x)
    _ -> int.compare(point_a.y, point_b.y)
  }
}

pub fn count_squares(points: List(Point)) -> Int {
  points
  |> list.flat_map(fn(point) {
    let others = list.filter(points, fn(other) { other != point })
    find_squares(point, others)
  })
  |> list.unique
  |> list.length
}

fn find_squares_by_vectors(points: set.Set(Point)) -> List(Square) {
  let pairs =
    points
    |> set.to_list
    |> list.combinations(2)

  pairs
  |> list.flat_map(fn(pairs) {
    let assert [p1, p2] = pairs
    let vector = vector_from_points(p1, p2)
    let clockwise_checks = clockwise_vectors(vector)
    let counterclockwise_checks = counterclockwise_vectors(vector)

    let clockwise_points =
      clockwise_checks |> list.map(fn(v) { add_vector(p2, v) })
    let counterclockwise_points =
      counterclockwise_checks |> list.map(fn(v) { add_vector(p2, v) })

    let clockwise_exists =
      clockwise_points |> list.all(fn(p) { set.contains(points, p) })
    let counterclockwise_exists =
      counterclockwise_points |> list.all(fn(p) { set.contains(points, p) })

    case clockwise_exists, counterclockwise_exists {
      True, True -> [
        make_square([p1, p2, ..clockwise_points]),
        make_square([p1, p2, ..counterclockwise_points]),
      ]
      True, False -> [make_square([p1, p2, ..clockwise_points])]
      False, True -> [make_square([p1, p2, ..counterclockwise_points])]
      _, _ -> []
    }
  })
  |> list.unique
}

fn find_squares(point: Point, others: List(Point)) -> List(Square) {
  let x_candidates = list.filter(others, fn(other) { other.x == point.x })
  let y_candidates = list.filter(others, fn(other) { other.y == point.y })
  list.flat_map(x_candidates, fn(x_candidate) {
    list.flat_map(y_candidates, fn(y_candidate) {
      list.filter_map(others, fn(corner_candidate) {
        let x_distance = corner_candidate.y - point.y
        let y_distance = corner_candidate.x - point.x
        let corner_exists =
          x_distance == y_distance
          && corner_candidate.x == y_candidate.x
          && corner_candidate.y == x_candidate.y
        case corner_exists {
          True -> {
            let sorted_points =
              [point, x_candidate, y_candidate, corner_candidate]
              |> list.sort(point_compare)
            Ok(Square(points: sorted_points))
          }
          _ -> Error("no corner")
        }
      })
    })
  })
}

fn make_grid(input: String) {
  input
  |> string.split("\n")
  |> list.map(fn(line) { line |> string.trim |> string.split("") })
  |> list.index_map(fn(line, y) {
    line
    |> list.index_map(fn(char, x) {
      case char {
        "#" -> Ok(Point(x, y))
        _ -> Error("nothing here")
      }
    })
  })
  |> list.flatten
  |> list.filter_map(function.identity)
}

pub fn part1(input: String) -> Int {
  input
  |> make_grid
  |> count_squares
}

pub fn count_squares_by_vectors(points: set.Set(Point)) -> Int {
  points
  |> find_squares_by_vectors
  |> list.length
}

pub fn part2(input: String) -> Int {
  let points = make_grid(input) |> set.from_list
  count_squares_by_vectors(points)
}
