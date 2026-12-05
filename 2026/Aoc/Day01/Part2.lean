module

import Std.Data.HashMap

namespace Aoc.Day01.Part2

def incCount [BEq α] [Hashable α] (m : Std.HashMap α Nat) (x : α) : Std.HashMap α Nat :=
  m.alter x (fun c => some (c.getD 0 + 1))

def countAll' [BEq α] [Hashable α] (m : Std.HashMap α Nat) (xs : List α) : Std.HashMap α Nat :=
  xs.foldl incCount m

def countAll [BEq α] [Hashable α] (xs : List α) : Std.HashMap α Nat :=
  countAll' {} xs

def extremeN (xs : List Int) (n : Nat) (le : Nat → Nat → Bool) : List Int :=
  xs
    |> countAll
    |>.toList.mergeSort (fun x y => le x.snd y.snd)
    |>.take n
    |>.map Prod.fst

public def go (input : String) : Option Int := do
  let xs ← input.lines.toList.mapM String.Slice.toInt?
  extremeN xs 3 (· ≤ ·) |> List.prod |> some

section
  variable {α} [BEq α] [Hashable α] [LawfulBEq α] [LawfulHashable α]

  theorem getD_incCount (x x' : α) (m : Std.HashMap α Nat) :
      (incCount m x).getD x' 0 = m.getD x' 0 + if x == x' then 1 else 0 := by
    unfold incCount
    rw [Std.HashMap.getD_alter, ← Std.HashMap.getD_eq_getD_getElem?]
    grind

  theorem count_countAll' (xs : List α) (x : α) (m : Std.HashMap α Nat) :
      (countAll' m xs).getD x 0 = m.getD x 0 + xs.count x := by
    unfold countAll'
    induction xs generalizing m with
    | nil => simp
    | cons x' xs ih =>
      simp
      rw [ih, getD_incCount, List.count_cons]
      grind

  theorem count_countAll (xs : List α) (x : α) : (countAll xs).getD x 0 = xs.count x := by
    unfold countAll
    rw [count_countAll']
    simp
end
