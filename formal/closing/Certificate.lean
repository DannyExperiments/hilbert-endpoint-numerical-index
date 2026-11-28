import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
namespace HilbertProbe
/-- Exact squared cost of moving a probe to the nearer admissible cap. The
orthogonal component changes length from sqrt(1-a²) to sqrt(1-s²). -/
theorem cap_displacement (s a r : ℝ) (hs : 0 ≤ s) (hsa : s ≤ a) (har : a ≤ r)
    (hr : r^2 ≤ 1/2) :
    (a-s)^2 + (Real.sqrt (1-a^2)-Real.sqrt (1-s^2))^2 ≤ 2*(r-s)^2 := by
  have a0 := hs.trans hsa
  have r0 := a0.trans har
  have a2 : a^2 ≤ r^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr har) (add_nonneg a0 r0)]
  have s2 : s^2 ≤ a^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hsa) (add_nonneg hs a0)]
  have ha := Real.sq_sqrt (show 0 ≤ 1-a^2 by linarith)
  have ht := Real.sq_sqrt (show 0 ≤ 1-s^2 by linarith)
  have va := Real.sqrt_nonneg (1-a^2)
  have vs := Real.sqrt_nonneg (1-s^2)
  have qa : a ≤ Real.sqrt (1-a^2) := by nlinarith
  have qs : s ≤ Real.sqrt (1-s^2) := by nlinarith
  have mono := Real.sqrt_le_sqrt (show 1-a^2 ≤ 1-s^2 by linarith)
  have factor : (Real.sqrt (1-s^2)-Real.sqrt (1-a^2)) *
      (Real.sqrt (1-s^2)+Real.sqrt (1-a^2)) = (a-s)*(a+s) := by nlinarith
  have hp : 0 < Real.sqrt (1-s^2)+Real.sqrt (1-a^2) := by nlinarith
  have bound : Real.sqrt (1-s^2)-Real.sqrt (1-a^2) ≤ a-s := by
    apply (mul_le_mul_iff_left₀ hp).mp
    rw [factor]
    exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  nlinarith [sq_le_sq' (show -(r-s) ≤ a-s by linarith) (show a-s ≤ r-s by linarith),
    sq_le_sq' (show -(r-s) ≤ Real.sqrt (1-a^2)-Real.sqrt (1-s^2) by linarith)
      (show Real.sqrt (1-a^2)-Real.sqrt (1-s^2) ≤ r-s by linarith)]
/-- The uniform six-Lipschitz comparison for the probe quotient with
the paper's probe increments and lower bound on the denominator. -/
theorem ratio_bound (N δ Qs Qr Ds Dr : ℝ) (hδ : 0 ≤ δ) (hDs : 0 < Ds)
    (hd : Ds ≤ Dr) (hq : Qs ≤ Qr) (hR : 0 ≤ Qr) (hqR : Qr ≤ Dr)
    (normBound : N ≤ Real.sqrt 2 * Ds)
    (qInc : Qr-Qs ≤ 2*N*Real.sqrt 2*δ)
    (dInc : Dr-Ds ≤ N*Real.sqrt 2*δ) : |Qr/Dr-Qs/Ds| ≤ 6*δ := by
  have hDr : 0 < Dr := hDs.trans_le hd
  have fact := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  have hupper := mul_le_mul_of_nonneg_right normBound (mul_nonneg (Real.sqrt_nonneg 2) hδ)
  have dmax : Dr-Ds ≤ 2*Ds*δ := by nlinarith
  have qmax : Qr-Qs ≤ 4*Ds*δ := by nlinarith
  have part : 0 ≤ Qr/Dr := div_nonneg hR hDr.le
  have part' : Qr/Dr ≤ 1 := (div_le_one hDr).mpr hqR
  have e := mul_le_mul_of_nonneg_right part' (sub_nonneg.mpr hd)
  have e0 := mul_nonneg part (sub_nonneg.mpr hd)
  have id : (Qr/Dr-Qs/Ds)*Ds = (Qr-Qs) - (Qr/Dr)*(Dr-Ds) := by
    field_simp
    ring
  rw [abs_le]
  constructor
  · apply (mul_le_mul_iff_left₀ hDs).mp
    rw [id]
    nlinarith [mul_nonneg hDs.le hδ]
  · apply (mul_le_mul_iff_left₀ hDs).mp
    rw [id]
    nlinarith [mul_nonneg hDs.le hδ]
end HilbertProbe
#print axioms HilbertProbe.cap_displacement
#print axioms HilbertProbe.ratio_bound
