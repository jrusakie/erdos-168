import Std
namespace SmoothDensity.Strip
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

-- theta = log_2(3), with 1054/665 < theta < 4701/2966.
theorem bracket : (2:Nat)^1054 < 3^665 ∧ (3:Nat)^2966 < 2^4701 ∧
    4701 * 665 = 1054 * 2966 + 1 ∧ 4228 < 1054+4701 := by decide +kernel

-- Relative counts of column i. The residue r labels -i-j for 0 <= j <= m.
def count (i r : Nat) : Nat :=
  let m := (i*2966)/4701
  (m+3-((6-i%3-r)%3))/3

def total (r start n : Nat) : Nat :=
  match n with
  | 0 => 0
  | 1 => count start r
  | k+2 =>
    let h := (k+2)/2
    total r start h + total r (start+h) (k+2-h)
termination_by n
decreasing_by all_goals omega

def state (n : Nat) := (total 0 1 n, total 1 1 n, total 2 1 n)
theorem lowWitness : state 96 = (996,994,995) := by decide +kernel
theorem highWitness : state 4228 = (1880895,1880898,1880898) := by decide +kernel

theorem gaps (q c₀ c₁ c₂ : Nat) (hq : q%3 ≠ 0) (hc : c₀+c₁+c₂=q) :
    3*c₀≠q ∧ 3*c₁≠q ∧ 3*c₂≠q := by omega

theorem binary4 (x y : Int) (p : Nat) (dx dy : Int)
    (hx : -2 ≤ dx ∧ dx ≤ 2) (hy : -2 ≤ dy ∧ dy ≤ 2) :
    let a := x+dx - if p=0 then 0 else 1
    let b := y+dy - if p=1 then 1 else 0
    ((x=3 ∧ y=3) → 0≤a ∧ 0≤b) ∧
    ((x= -2 ∧ y= -1) → p≠0 → a<0 ∨ b<0) := by
  dsimp
  split <;> split <;> omega
end SmoothDensity.Strip
