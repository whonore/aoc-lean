module

import Aoc.Day01.Part1
import Aoc.Day01.Part2

namespace Aoc.Day01

def root := System.mkFilePath ["Aoc", "Day01"]

public def go (part : String) (input : String) : IO UInt32 := do
  let f := match part with
    | "1" => some Aoc.Day01.Part1.go
    | "2" => some Aoc.Day01.Part2.go
    | _ => none
  match f with
  | some f => do
    let out := f (← IO.FS.readFile (root / input))
    IO.println s!"{out}"
    pure 0
  | none => do
    IO.eprintln s!"Invalid part: {part}"
    pure 1
