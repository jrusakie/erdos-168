import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! Exact check of a Farey interval and the size of its first inversion.
The proof of periodicity and the passage to the density are in the paper. -/
namespace SmoothDensity
open Real Finset
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem logTwo :
    (693147180559945309417232121458 / 10^30 : ℝ) ≤ log 2 ∧
    log 2 ≤ 693147180559945309417232121459 / 10^30 := by
  have a := Real.sum_range_le_log_div (x := 1/3) (by norm_num) (by norm_num) 34
  have b := Real.log_div_le_sum_range_add (x := 1/3) (by norm_num) (by norm_num) 34
  norm_num [Finset.sum_range_succ] at a b
  constructor <;> linarith

theorem logRatio :
    (405465108108164381978013115464 / 10^30 : ℝ) ≤ log 3 - log 2 ∧
    log 3 - log 2 ≤ 405465108108164381978013115465 / 10^30 := by
  have a := Real.sum_range_le_log_div (x := 1/5) (by norm_num) (by norm_num) 23
  have b := Real.log_div_le_sum_range_add (x := 1/5) (by norm_num) (by norm_num) 23
  norm_num [Finset.sum_range_succ] at a b
  rw [Real.log_div (by norm_num) (by norm_num)] at a b
  constructor <;> linarith

def p : ℕ := 217976794617
def q : ℕ := 137528045312
def u : ℕ := 1193652440098
def v : ℕ := 753110839881

theorem integers :
    p*v = q*u+1 ∧ (p+q)%3 ≠ 0 ∧ (p+u)%3 = 1 ∧ (q+v)%3 = 2 ∧
    1024 ≤ p ∧ 6*p+100000000000+15 < p+u ∧ p+u < p^2 ∧
    19*q < 12*p ∧ 5*p < 8*q ∧ 19*v < 12*u ∧ 5*u < 8*v := by
  decide +kernel

theorem interval :
    (u : ℝ) * log 2 < (v : ℝ) * log 3 ∧
    (1:ℝ) < 2 * ((q+v:ℕ) : ℝ) * (((p+u:ℕ) : ℝ) * log 2 - ((q+v:ℕ) : ℝ) * log 3) ∧
    ((q+v:ℕ) : ℝ) * (((p+u:ℕ) : ℝ) * log 2 - ((q+v:ℕ) : ℝ) * log 3) < 2 := by
  obtain ⟨a,b⟩ := logTwo
  obtain ⟨c,d⟩ := logRatio
  norm_num [p,q,u,v]
  constructor
  · linarith
  constructor <;> linarith

end SmoothDensity
