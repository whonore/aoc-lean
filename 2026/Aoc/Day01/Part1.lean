module

import Std.Data.HashMap

namespace Aoc.Day01.Part1

def countAll (xs : List Int) : Std.HashMap Int Nat :=
  xs.foldl
    (fun m x => Std.HashMap.alter m x (fun c => some (c.getD 0 + 1)))
    (Std.HashMap.emptyWithCapacity xs.length)

public def go (input : String) : Option Int := do
  let xs ← input.lines.toList.mapM String.Slice.toInt?
  match (countAll xs).iter.toList.mergeSort (fun x y => x.snd ≥ y.snd) with
  | (x, _) :: (y, _) :: (z, _) :: _ => some (x * y * z)
  | _ => none
