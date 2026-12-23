import Std

/-! Integer certificate for the 5 by 5 window in the first-crossing lemma.
All arguments of floorScaled needed here are between -3 and 4 for
the correction, and between -4 and 4 for the small board. -/
namespace SmoothDensity.Window

def floorScaled (x : Int) : Int := (19*x) / 12

def cell (i j k : Int) : Int :=
  let n := i + 1 + floorScaled (j-k)
  max 0 n

def small (i j c : Int) : Int :=
  ((List.range 9).map fun k =>
    let k' := Int.ofNat k
    let residue := (c+i-j+k') % 3
    (cell i j k' + 2 - residue) / 3).sum

def shift (r i j c : Int) : Int :=
  match r,(j-i)%3 with
  | 1,1 => if c == 0 then 1 else 0
  | 1,2 => if c == 2 then 0 else 1
  | 2,1 => if c == 1 then -1 else 0
  | 2,2 => if c == 0 then 1 else 0
  | _,_ => 0

def gamma (j lower c : Int) : Int :=
  let t := fun k : Int => 1 + floorScaled (j-k) - (if k == j then 1-lower else 0)
  let d := fun k : Int => t k - t (k+1)
  if d 0 == 2 && c == (t 0 - 1 + j)%3 then 1
  else if d 0 == 1 && d 1 == 2 && d 2 == 2 && c == (t 0 + j)%3 then 1
  else 0

def delta (r i j : Int) : Int :=
  let v := fun c => small i j c + shift r i j c
  let cost := fun l u =>
    let a := fun c => v c - gamma j l c - (if c == 0 then 2-l-u else 0)
    min (a 0) (min (a 1) (a 2))
  cost 1 1 + cost 0 0 - cost 1 0 - cost 0 1

def score (r : Int) : Int :=
  ((List.range 5).map fun i =>
    ((List.range 5).map fun j =>
      delta r (Int.ofNat i) (Int.ofNat j) * 2^((4:Nat)-i) * 3^((4:Nat)-j)).sum).sum

set_option maxHeartbeats 6000000
theorem window : score 1 = 236 ∧ score 2 = -318 := by
  decide +kernel

end SmoothDensity.Window
