import Target
import Erdos18.MainTheorem

theorem wishpool_solution : wishpool_target_prop := by
  intro ε hε
  obtain ⟨C, hC⟩ := Erdos18.erdos18_alpha5
  have h0 : 0 ≤ max C 0 := le_max_right _ _
  have small := ((isLittleO_log_rpow_rpow_atTop 5 hε).const_mul_left
    (max C 0 + 1)).comp_tendsto tendsto_natCast_atTop_atTop
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (small.bound (show (0 : ℝ) < 1 by norm_num))
  refine ⟨max 2 N, le_max_left _ _, ?_⟩
  intro n hn
  obtain ⟨hn₂, hnN⟩ := max_le_iff.mp hn
  have hl := Real.log_pos (show 1 < (n : ℝ) by exact_mod_cast (by omega : 1 < n))
  have hp : 0 < (Real.log (n : ℝ)) ^ 5 := by positivity
  have hc : erdos18Covers n.factorial ⌊max C 0 * (Real.log (n : ℝ)) ^ 5⌋₊ := by
    intro t ht hlt
    obtain ⟨D, hD, hsum, hcard⟩ := hC n hn₂ t ht hlt.le
    refine ⟨D, ?_, Nat.le_floor (hcard.trans ?_), hsum⟩
    · intro d hd
      exact Nat.mem_divisors.mpr ⟨(hD d hd).1, (Nat.factorial_pos n).ne'⟩
    · exact mul_le_mul_of_nonneg_right (le_max_left C 0) hp.le
  have hu : erdos18H n.factorial ≤ ⌊max C 0 * (Real.log (n : ℝ)) ^ 5⌋₊ :=
    Nat.sInf_le hc
  have h := hN n hnN
  change ‖(max C 0 + 1) * Real.log (n : ℝ) ^ (5 : ℝ)‖ ≤ 1 * ‖(n : ℝ) ^ ε‖ at h
  have hr : Real.log (n : ℝ) ^ (5 : ℝ) = Real.log (n : ℝ) ^ (5 : ℕ) := by norm_cast
  rw [hr, one_mul, Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity)] at h
  refine lt_of_lt_of_le (lt_of_le_of_lt
    ((Nat.cast_le.mpr hu).trans (Nat.floor_le (mul_nonneg h0 hp.le))) ?_) h
  rw [add_mul, one_mul]
  exact lt_add_of_pos_right _ hp
