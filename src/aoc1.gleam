import gleam/int
import gleam/io
import gleam/list
import gleam/string

const input = "3   4
4   3
2   5
1   3
3   9
3   3"

pub fn main() {
  let lines = input |> string.split("\n")

  let pairs =
    lines
    |> list.map(fn(line) {
      string.split(line, "   ")
      |> list.map(fn(char) {
        let assert Ok(x) = int.parse(char)
        x
      })
    })

  let #(list1, list2) =
    list.fold(pairs, #([], []), fn(acc, pair) {
      let assert [left, right] = pair
      let #(list1, list2) = acc
      #([left, ..list1], [right, ..list2])
    })

  let list1 = list.sort(list1, int.compare)
  let list2 = list.sort(list2, int.compare)

  let result =
    list.zip(list1, list2)
    |> list.map(fn(tuple) {
      let #(it1, it2) = tuple
      int.absolute_value(it2 - it1)
    })
    |> int.sum
  io.debug(result)
  io.println("Hello from aoc1!")
}
