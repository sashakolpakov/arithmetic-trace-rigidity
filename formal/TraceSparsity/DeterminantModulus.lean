import TraceSparsity.Chebyshev
import TraceSparsity.Asymptotics
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# The determinant modulus

All ring identities hold after reduction to a residue ring with zero divisors.
The two counting hypotheses in the last part refer to the same norm ball.
-/

namespace TraceSparsity

section Recurrence

variable {R : Type*} [CommRing R]

/-- Addition formula in the normalization C₀ = 0, C₁ = 1. -/
theorem q_add_succ (x : R) (n m : ℕ) :
    q x (n + m + 1) = q x (n+1) * q x (m+1) - q x n * q x m := by
  induction m using Nat.twoStepInduction with
  | zero => simp
  | one => simp [q_succ_succ, mul_comm]
  | more m ih0 ih1 =>
    rw [show n + (m + 2) + 1 = (n + m + 1) + 2 by omega, q_succ_succ,
        show n + m + 1 + 1 = n + (m + 1) + 1 by omega, ih1, ih0,
        show m + 2 + 1 = (m + 1) + 2 by omega, q_succ_succ x (m+1),
        q_succ_succ x m]
    ring

/-- Set n = N − 1 to obtain the determinant Q² − P² = C_{2N−1}. -/
theorem determinant_recurrence (x : R) (n : ℕ) :
    q x (n + n + 1) = q x (n+1)^2 - q x n^2 := by
  simpa only [sq] using q_add_succ x n n

open Matrix

/-- Cayley–Hamilton in the exact form needed for a unimodular matrix. -/
theorem unimodular_power (A : Matrix (Fin 2) (Fin 2) R) (h : A.det = 1) (n : ℕ) :
    A^(n+1) = q A.trace (n+1) • A - q A.trace n • (1 : Matrix _ _ R) := by
  have hCH : A^2 = A.trace • A - 1 := by
    rw [Matrix.det_fin_two] at h
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [sq, Matrix.mul_apply, Matrix.trace, Fin.sum_univ_two] <;>
      first | ring1 | linear_combination -h
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, sub_mul, Matrix.smul_mul, Matrix.smul_mul, one_mul, ← sq,
        hCH, smul_sub, smul_smul, q_succ_succ, sub_smul, mul_comm (q _ _)]
    abel

/-- A zero recurrence value gives a scalar power. Its scalar squares to one
by Cassini, independently of any cancellation law in the residue ring. -/
theorem scalar_power_of_recurrence_zero (A : Matrix (Fin 2) (Fin 2) R)
    (h : A.det = 1) (n : ℕ) (hzero : q A.trace (n+1) = 0) :
    A^(n+1) = (-q A.trace n) • (1 : Matrix _ _ R) ∧ (-q A.trace n)^2 = 1 := by
  constructor
  · simp [unimodular_power A h n, hzero]
  · have hc := q_cassini A.trace n
    rw [q_succ_succ, hzero] at hc
    linear_combination hc

/-- Taking H = a^{−(N−1)}γ in the residue ring identifies the other
trace as the scalar times the first. The scalar is a unit even over a
nonreduced ring. -/
theorem determinant_trace_residue (A H : Matrix (Fin 2) (Fin 2) R)
    (h : A.det = 1) (n : ℕ) (hzero : q A.trace (n+1) = 0) :
    IsUnit (-q A.trace n) ∧ (A^(n+1) * H).trace = (-q A.trace n) * H.trace := by
  obtain ⟨hpower, hsquare⟩ := scalar_power_of_recurrence_zero A h n hzero
  constructor
  · exact ⟨⟨-q A.trace n, -q A.trace n, by simpa [sq] using hsquare, by simpa [sq] using hsquare⟩, rfl⟩
  · rw [hpower, Matrix.smul_mul, one_mul, Matrix.trace_smul, smul_eq_mul]

/-- Prescribe the trace r, the top-left entry a, and a unit lower-left
entry u. The determinant equation determines the upper-right entry.
Injection gives at least |R| |Rˣ| representatives of each trace. -/
theorem determinant_trace_fiber_lower [Fintype R] [DecidableEq R] (r : R) :
    Fintype.card R * Fintype.card Rˣ ≤
      Fintype.card {A : Matrix (Fin 2) (Fin 2) R // A.det = 1 ∧ A.trace = r} := by
  let f (p : R × Rˣ) : {A : Matrix (Fin 2) (Fin 2) R // A.det = 1 ∧ A.trace = r} := by
    let a := p.1
    let u := p.2
    refine ⟨!![a, (a * (r - a) - 1) * ↑u⁻¹; ↑u, r - a], ?_, ?_⟩
    · simp [Matrix.det_fin_two, mul_assoc]
    · simp [Matrix.trace, Fin.sum_univ_two]
  rw [← Fintype.card_prod]
  apply Fintype.card_le_of_injective f
  intro p p' hp
  apply Prod.ext
  · exact congrArg (fun M => M.val 0 0) hp
  · apply Units.ext
    exact congrArg (fun M => M.val 1 0) hp

end Recurrence

/-- Each residue r supports at least w² pairs. Multiplication by the scalar
is a permutation σ of the residues; the sets counted by A and B can have
very different sizes. -/
theorem determinant_residue_cauchy {ι : Type*} [Fintype ι] (σ : Equiv.Perm ι)
    (A B : ι → ℝ) (hA : ∀ i, 0 ≤ A i) (hB : ∀ i, 0 ≤ B i)
    {w : ℝ} (hw : 0 ≤ w) (hpair : ∀ i, w^2 ≤ A i * B (σ i)) :
    ((Fintype.card ι : ℝ) * w)^2 ≤ (∑ i, A i) * ∑ i, B i := by
  classical
  have hone (i : ι) : w ≤ Real.sqrt (A i) * Real.sqrt (B (σ i)) := by
    simpa [Real.sqrt_mul (hA i), Real.sqrt_sq hw] using Real.sqrt_le_sqrt (hpair i)
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun i _ => hone i)
  have hcs := Real.sum_sqrt_mul_sqrt_le Finset.univ hA (fun i => hB (σ i))
  rw [Equiv.sum_comp σ B] at hcs
  have hbound : (Fintype.card ι : ℝ) * w ≤ Real.sqrt (∑ i, A i) * Real.sqrt (∑ i, B i) := by
    simpa using hsum.trans hcs
  have hsquare := pow_le_pow_left₀ (by positivity) hbound 2
  simpa only [mul_pow, Real.sq_sqrt (Finset.sum_nonneg (fun i _ => hA i)),
    Real.sq_sqrt (Finset.sum_nonneg (fun i _ => hB i))] using hsquare

/-- If each residue receives mass at least c T² α/q and a numerical pair
has at most M preimages, then the support bound k T² U cancels the radius.
Here k = 4K² and U = ‖a‖^(2N−1) in the linear-growth argument. -/
theorem determinant_radius_cancellation {ι : Type*} [Fintype ι] [Nonempty ι]
    (σ : Equiv.Perm ι) (A B : ι → ℝ) (hA : ∀ i, 0 ≤ A i) (hB : ∀ i, 0 ≤ B i)
    {T c α M k U : ℝ} (hT : 0 < T) (hc : 0 < c) (hα : 0 < α) (hM : 0 < M)
    (hmass : ∀ i, c * T^2 * α ≤ (Fintype.card ι : ℝ) * M * (A i * B (σ i)))
    (hsupport : (∑ i, A i) * ∑ i, B i ≤ k * T^2 * U) :
    (Fintype.card ι : ℝ) * c * α ≤ k * M * U := by
  let q : ℝ := Fintype.card ι
  have hq : 0 < q := by dsimp [q]; positivity
  let v := c * T^2 * α / (q * M)
  have hv : 0 ≤ v := by dsimp [v]; positivity
  have hpair (i : ι) : (Real.sqrt v)^2 ≤ A i * B (σ i) := by
    rw [Real.sq_sqrt hv]
    exact (div_le_iff₀ (mul_pos hq hM)).mpr (by simpa only [mul_comm (A i * B (σ i))] using hmass i)
  have h := (determinant_residue_cauchy σ A B hA hB (Real.sqrt_nonneg _) hpair).trans hsupport
  change (q * Real.sqrt v)^2 ≤ _ at h
  rw [mul_pow, Real.sq_sqrt hv] at h
  dsimp [v] at h
  field_simp [hq.ne', hM.ne'] at h
  change q * c * α ≤ k * M * U
  exact le_of_mul_le_mul_right (a := T^2) (by
    cancel_denoms at h
    nlinarith only [h]) (sq_pos_of_pos hT)

/-- Once the radius slope and the word-length bound are fixed, an arbitrary
positive loss in the trace exponent costs at most that loss times a fixed
slope. The multiplicative growth constant can depend on the loss and drops
out on taking the moving-parameter limit. -/
theorem critical_support_loss {slope : ℝ} (hslope : 0 ≤ slope) (loss : ℕ → ℝ)
    (hloss : ∀ n, 0 ≤ loss n)
    (h : ∀ η : ℝ, 0 < η → ∃ error : ℕ → ℝ,
      Filter.Tendsto error Filter.atTop (nhds 0) ∧
      ∀ᶠ n : ℕ in Filter.atTop, loss n ≤ η * slope + error n) :
    Filter.Tendsto loss Filter.atTop (nhds 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let η := ε / (2 * (slope + 1))
  have hη : 0 < η := by dsimp [η]; positivity
  obtain ⟨error, hzero, hbound⟩ := h η hη
  have hsmall := (tendsto_order.mp hzero).2 (ε/2) (half_pos hε)
  have hηbound : η * slope ≤ ε/2 := by
    dsimp [η]
    field_simp
    nlinarith
  filter_upwards [hsmall, hbound] with n hn hle
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (hloss n)]
  linarith

/-- Apply critical growth to the logarithm of a trace support. S is the
logarithm of its enclosing radius, a is the logarithm of its cardinality,
and S/(m+1) has a fixed upper bound. The constant Kη may depend on η.
The excess over the linear-growth budget, divided by m+1, tends to zero. -/
theorem critical_log_support (a S : ℕ → ℝ) {slope : ℝ} (hslope : 0 ≤ slope)
    (hscale : ∀ᶠ m : ℕ in Filter.atTop, S m ≤ slope * ((m : ℝ) + 1))
    (hgrowth : ∀ η : ℝ, 0 < η → ∃ K : ℝ,
      ∀ᶠ m : ℕ in Filter.atTop, a m ≤ (1 + η) * S m + K) :
    Filter.Tendsto (fun m : ℕ => max 0 ((a m - S m) / ((m : ℝ) + 1)))
      Filter.atTop (nhds 0) := by
  apply critical_support_loss hslope _ (fun _ => le_max_left _ _)
  intro η hη
  obtain ⟨K, hK⟩ := hgrowth η hη
  refine ⟨fun m : ℕ => |K| * (1 / ((m : ℝ) + 1)), ?_, ?_⟩
  · simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul |K|
  filter_upwards [hscale, hK] with m hm hcard
  apply max_le (by positivity)
  have hpos : (0 : ℝ) < m+1 := by positivity
  apply (div_le_iff₀ hpos).mpr
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left hm hη.le, le_abs_self K]

end TraceSparsity
