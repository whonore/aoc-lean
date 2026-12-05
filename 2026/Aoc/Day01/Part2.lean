module

import Std.Data.HashMap

namespace Aoc.Day01.Part2

def countAll (xs : List Int) : Std.HashMap Int Nat :=
  xs.foldl
    (fun m x => Std.HashMap.alter m x (fun c => some (c.getD 0 + 1)))
    (Std.HashMap.emptyWithCapacity xs.length)

def extremeN (xs : List Int) (n : Nat) (le : Nat → Nat → Bool) : List Int :=
  xs
    |> countAll
    |>.iter.toList.mergeSort (fun x y => le x.snd y.snd)
    |>.take n
    |>.map Prod.fst

public def go (input : String) : Option Int := do
  let xs ← input.lines.toList.mapM String.Slice.toInt?
  extremeN xs 3 (· ≤ ·) |> List.prod |> some
