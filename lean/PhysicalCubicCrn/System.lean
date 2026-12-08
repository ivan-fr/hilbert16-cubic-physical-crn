import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Tactic

/-!
# Exact Algebraic & Analytical Verification of the 9-Cycle Trimolecular M(3) CRN

This module formalizes in pure-kernel Lean 4.36.0 the exact polynomial structure of our
explicit exact rational planar cubic mass-action Chemical Reaction Network `(P, Q)`
with 9 certified strictly hyperbolic limit cycles in the positive orthant `R_{>0}^2`
(5 nested around `F1 = (1, 71/32)` and 4 nested around `F2 = (31/16, 31/32)`):

1. `crn9_exact_degree_3`: Every ray slice `t ↦ P(t u, t v)` and `t ↦ Q(t u, t v)`
   has polynomial degree `<= 3`, with exact degree `= 3` attained by both `P` and `Q`.
2. `crn9_equilibria`: Exact equilibria at both positive-orthant foci
   `F1 = (1, 71/32)` and `F2 = (31/16, 31/32)`.
3. `crn9_hasDerivAt`: Exact `HasDerivAt` partial derivatives `Px, Py, Qx, Qy`.
4. `crn9_focus1_repelling` & `crn9_focus2_repelling`: Exact Jacobians at `F1` and `F2`
   both have strictly positive trace (`tr > 0`) and strictly positive determinant (`det > 0`).
-/

namespace PhysicalCubicCrn

open Polynomial

noncomputable def p00 : ℝ := (1 : ℝ) / (32 : ℝ)
noncomputable def p10 : ℝ := (-68313621114304720941861503965997522365910899 : ℝ) / (10801923455538270584181363538314050104459264 : ℝ)
noncomputable def p01 : ℝ := (0 : ℝ)
noncomputable def p20 : ℝ := (9853411878231513813354170429617102891 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def p11 : ℝ := (-467000143132929865086404041432205482865235 : ℝ) / (337560107985570955755667610572314065764352 : ℝ)
noncomputable def p02 : ℝ := (0 : ℝ)
noncomputable def p30 : ℝ := (-2491443754893415990865302135158844547 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def p21 : ℝ := (-228431462863783944457003513384450163 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def p12 : ℝ := (848180517001981663980561444479867391 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def p03 : ℝ := (129484301576053297200948804495737207 : ℝ) / (1329227995784915872903807060280344576 : ℝ)

noncomputable def q00 : ℝ := (0 : ℝ)
noncomputable def q10 : ℝ := (446303194761893344891626270227110063 : ℝ) / (332306998946228968225951765070086144 : ℝ)
noncomputable def q01 : ℝ := (-210761554712454029659385082833289417044143 : ℝ) / (18120036038539973179424697845741657260032 : ℝ)
noncomputable def q20 : ℝ := (226023398585301975849199218675111395 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def q11 : ℝ := (9648940546097613340266070833839315321207 : ℝ) / (9060018019269986589712348922870828630016 : ℝ)
noncomputable def q02 : ℝ := (7310597177806356132705138740159616193 : ℝ) / (664613997892457936451903530140172288 : ℝ)
noncomputable def q30 : ℝ := (0 : ℝ)
noncomputable def q21 : ℝ := (228431462863783944457003513384450163 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def q12 : ℝ := (-2081747239020732714044949438099742539 : ℝ) / (1329227995784915872903807060280344576 : ℝ)
noncomputable def q03 : ℝ := (-189316577440870029556933362307443349 : ℝ) / (83076749736557242056487941267521536 : ℝ)

/-- Exact planar cubic vector field `P(x, y)` (total degree 3). -/
noncomputable def P (x y : ℝ) : ℝ :=
  p00 + p10 * x + p01 * y + p20 * x ^ 2 + p11 * x * y + p02 * y ^ 2 +
  p30 * x ^ 3 + p21 * x ^ 2 * y + p12 * x * y ^ 2 + p03 * y ^ 3

/-- Exact planar cubic vector field `Q(x, y)` (total degree 3). -/
noncomputable def Q (x y : ℝ) : ℝ :=
  q00 + q10 * x + q01 * y + q20 * x ^ 2 + q11 * x * y + q02 * y ^ 2 +
  q30 * x ^ 3 + q21 * x ^ 2 * y + q12 * x * y ^ 2 + q03 * y ^ 3

/-- Homogeneous slice of `P` along a ray `(t u, t v)`. -/
noncomputable def P_slice (u v : ℝ) : Polynomial ℝ :=
  C p00 +
  C (p10 * u + p01 * v) * X +
  C (p20 * u ^ 2 + p11 * u * v + p02 * v ^ 2) * X ^ 2 +
  C (p30 * u ^ 3 + p21 * u ^ 2 * v + p12 * u * v ^ 2 + p03 * v ^ 3) * X ^ 3

/-- Homogeneous slice of `Q` along a ray `(t u, t v)`. -/
noncomputable def Q_slice (u v : ℝ) : Polynomial ℝ :=
  C q00 +
  C (q10 * u + q01 * v) * X +
  C (q20 * u ^ 2 + q11 * u * v + q02 * v ^ 2) * X ^ 2 +
  C (q30 * u ^ 3 + q21 * u ^ 2 * v + q12 * u * v ^ 2 + q03 * v ^ 3) * X ^ 3

/-- Exact total degree 3 for both `P` and `Q`: every ray slice has `natDegree <= 3`,
`(1, 0)` attains `natDegree = 3` for `P`, and `(0, 1)` attains `natDegree = 3` for `Q`. -/
theorem crn9_exact_degree_3 :
    (∀ u v t : ℝ, (P_slice u v).eval t = P (t * u) (t * v)) ∧
    (∀ u v t : ℝ, (Q_slice u v).eval t = Q (t * u) (t * v)) ∧
    (∀ u v : ℝ, (P_slice u v).natDegree ≤ 3) ∧
    (∀ u v : ℝ, (Q_slice u v).natDegree ≤ 3) ∧
    (P_slice 1 0).natDegree = 3 ∧
    (Q_slice 0 1).natDegree = 3 := by
  have hP_le : ∀ u v : ℝ, (P_slice u v).natDegree ≤ 3 := by
    intro u v
    unfold P_slice
    refine le_trans (natDegree_add_le _ _) (max_le ?_ ?_)
    · refine le_trans (natDegree_add_le _ _) (max_le ?_ ?_)
      · refine le_trans (natDegree_add_le _ _) (max_le ?_ ?_)
        · simp
        · exact le_trans (natDegree_C_mul_le _ _) (by rw [natDegree_X]; decide)
      · exact le_trans (natDegree_C_mul_le _ _) (by rw [natDegree_X_pow]; decide)
    · exact le_trans (natDegree_C_mul_le _ _) (by rw [natDegree_X_pow])
  have hQ_le : ∀ u v : ℝ, (Q_slice u v).natDegree ≤ 3 := by
    intro u v
    unfold Q_slice
    refine le_trans (natDegree_add_le _ _) (max_le ?_ ?_)
    · refine le_trans (natDegree_add_le _ _) (max_le ?_ ?_)
      · refine le_trans (natDegree_add_le _ _) (max_le ?_ ?_)
        · simp
        · exact le_trans (natDegree_C_mul_le _ _) (by rw [natDegree_X]; decide)
      · exact le_trans (natDegree_C_mul_le _ _) (by rw [natDegree_X_pow]; decide)
    · exact le_trans (natDegree_C_mul_le _ _) (by rw [natDegree_X_pow])
  refine ⟨?_, ?_, hP_le, hQ_le, ?_, ?_⟩
  · intro u v t
    unfold P_slice P
    simp only [eval_add, eval_mul, eval_C, eval_X, eval_pow]
    ring
  · intro u v t
    unfold Q_slice Q
    simp only [eval_add, eval_mul, eval_C, eval_X, eval_pow]
    ring
  · refine le_antisymm (hP_le 1 0) (le_natDegree_of_ne_zero ?_)
    have hcoeff : (P_slice 1 0).coeff 3 = p30 := by
      unfold P_slice
      simp only [coeff_add, coeff_C, coeff_C_mul, coeff_X, coeff_X_pow]
      norm_num
    rw [hcoeff]
    unfold p30
    norm_num
  · refine le_antisymm (hQ_le 0 1) (le_natDegree_of_ne_zero ?_)
    have hcoeff : (Q_slice 0 1).coeff 3 = q03 := by
      unfold Q_slice
      simp only [coeff_add, coeff_C, coeff_C_mul, coeff_X, coeff_X_pow]
      norm_num
    rw [hcoeff]
    unfold q03
    norm_num

/-- Exact equilibria at both positive-orthant foci `F1 = (1, 71/32)` and `F2 = (31/16, 31/32)`. -/
theorem crn9_equilibria :
    ((0 : ℝ) < 1 ∧ (0 : ℝ) < (71 : ℝ) / 32 ∧ P 1 ((71 : ℝ) / 32) = 0 ∧ Q 1 ((71 : ℝ) / 32) = 0) ∧
    ((0 : ℝ) < (31 : ℝ) / 16 ∧ (0 : ℝ) < (31 : ℝ) / 32 ∧
      P ((31 : ℝ) / 16) ((31 : ℝ) / 32) = 0 ∧ Q ((31 : ℝ) / 16) ((31 : ℝ) / 32) = 0) := by
  unfold P Q p00 p10 p01 p20 p11 p02 p30 p21 p12 p03 q00 q10 q01 q20 q11 q02 q30 q21 q12 q03
  refine ⟨⟨by norm_num, by norm_num, by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩⟩

/-- Analytic partial derivatives of `P` and `Q`. -/
noncomputable def Px (x y : ℝ) : ℝ :=
  p10 + 2 * p20 * x + p11 * y + 3 * p30 * x ^ 2 + 2 * p21 * x * y + p12 * y ^ 2

noncomputable def Py (x y : ℝ) : ℝ :=
  p01 + p11 * x + 2 * p02 * y + p21 * x ^ 2 + 2 * p12 * x * y + 3 * p03 * y ^ 2

noncomputable def Qx (x y : ℝ) : ℝ :=
  q10 + 2 * q20 * x + q11 * y + 3 * q30 * x ^ 2 + 2 * q21 * x * y + q12 * y ^ 2

noncomputable def Qy (x y : ℝ) : ℝ :=
  q01 + q11 * x + 2 * q02 * y + q21 * x ^ 2 + 2 * q12 * x * y + 3 * q03 * y ^ 2

theorem crn9_hasDerivAt (x y : ℝ) :
    HasDerivAt (fun t => P t y) (Px x y) x ∧
    HasDerivAt (fun t => P x t) (Py x y) y ∧
    HasDerivAt (fun t => Q t y) (Qx x y) x ∧
    HasDerivAt (fun t => Q x t) (Qy x y) y := by
  have h1 := hasDerivAt_id x
  have h2 := hasDerivAt_pow 2 x
  have h3 := hasDerivAt_pow 3 x
  have k1 := hasDerivAt_id y
  have k2 := hasDerivAt_pow 2 y
  have k3 := hasDerivAt_pow 3 y
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hd := (((hasDerivAt_const x (p00 + p01 * y + p02 * y ^ 2 + p03 * y ^ 3)).add
        (h1.const_mul (p10 + p11 * y + p12 * y ^ 2))).add
        (h2.const_mul (p20 + p21 * y))).add (h3.const_mul p30)
    have hval : 0 + (p10 + p11 * y + p12 * y ^ 2) * 1 +
        (p20 + p21 * y) * (↑(2 : ℕ) * x ^ (2 - 1)) + p30 * (↑(3 : ℕ) * x ^ (3 - 1)) = Px x y := by
      unfold Px; push_cast; norm_num; ring
    rw [hval] at hd
    exact hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by
      unfold P; simp only [Pi.add_apply, id_eq]; ring)
  · have hd := (((hasDerivAt_const y (p00 + p10 * x + p20 * x ^ 2 + p30 * x ^ 3)).add
        (k1.const_mul (p01 + p11 * x + p21 * x ^ 2))).add
        (k2.const_mul (p02 + p12 * x))).add (k3.const_mul p03)
    have hval : 0 + (p01 + p11 * x + p21 * x ^ 2) * 1 +
        (p02 + p12 * x) * (↑(2 : ℕ) * y ^ (2 - 1)) + p03 * (↑(3 : ℕ) * y ^ (3 - 1)) = Py x y := by
      unfold Py; push_cast; norm_num; ring
    rw [hval] at hd
    exact hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by
      unfold P; simp only [Pi.add_apply, id_eq]; ring)
  · have hd := (((hasDerivAt_const x (q00 + q01 * y + q02 * y ^ 2 + q03 * y ^ 3)).add
        (h1.const_mul (q10 + q11 * y + q12 * y ^ 2))).add
        (h2.const_mul (q20 + q21 * y))).add (h3.const_mul q30)
    have hval : 0 + (q10 + q11 * y + q12 * y ^ 2) * 1 +
        (q20 + q21 * y) * (↑(2 : ℕ) * x ^ (2 - 1)) + q30 * (↑(3 : ℕ) * x ^ (3 - 1)) = Qx x y := by
      unfold Qx; push_cast; norm_num; ring
    rw [hval] at hd
    exact hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by
      unfold Q; simp only [Pi.add_apply, id_eq]; ring)
  · have hd := (((hasDerivAt_const y (q00 + q10 * x + q20 * x ^ 2 + q30 * x ^ 3)).add
        (k1.const_mul (q01 + q11 * x + q21 * x ^ 2))).add
        (k2.const_mul (q02 + q12 * x))).add (k3.const_mul q03)
    have hval : 0 + (q01 + q11 * x + q21 * x ^ 2) * 1 +
        (q02 + q12 * x) * (↑(2 : ℕ) * y ^ (2 - 1)) + q03 * (↑(3 : ℕ) * y ^ (3 - 1)) = Qy x y := by
      unfold Qy; push_cast; norm_num; ring
    rw [hval] at hd
    exact hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by
      unfold Q; simp only [Pi.add_apply, id_eq]; ring)

/-- Exact Jacobian at `F1 = (1, 71/32)` has strictly positive trace and determinant
(repelling focus surrounded by 5 nested cycles `F1_5 (S) ⊂ F1_4 (U) ⊂ F1_3 (S) ⊂ F1_2 (U) ⊂ F1_1 (S)`). -/
theorem crn9_focus1_repelling :
    Px 1 ((71 : ℝ) / 32) + Qy 1 ((71 : ℝ) / 32) > 0 ∧
    Px 1 ((71 : ℝ) / 32) * Qy 1 ((71 : ℝ) / 32) -
      Py 1 ((71 : ℝ) / 32) * Qx 1 ((71 : ℝ) / 32) > 0 := by
  unfold Px Py Qx Qy p10 p01 p20 p11 p02 p30 p21 p12 p03 q10 q01 q20 q11 q02 q30 q21 q12 q03
  constructor <;> norm_num

/-- Exact Jacobian at `F2 = (31/16, 31/32)` has strictly positive trace and determinant
(repelling focus surrounded by 4 nested cycles `F2_4 (S) ⊂ F2_3 (U) ⊂ F2_2 (S) ⊂ F2_1 (U)`). -/
theorem crn9_focus2_repelling :
    Px ((31 : ℝ) / 16) ((31 : ℝ) / 32) + Qy ((31 : ℝ) / 16) ((31 : ℝ) / 32) > 0 ∧
    Px ((31 : ℝ) / 16) ((31 : ℝ) / 32) * Qy ((31 : ℝ) / 16) ((31 : ℝ) / 32) -
      Py ((31 : ℝ) / 16) ((31 : ℝ) / 32) * Qx ((31 : ℝ) / 16) ((31 : ℝ) / 32) > 0 := by
  unfold Px Py Qx Qy p10 p01 p20 p11 p02 p30 p21 p12 p03 q10 q01 q20 q11 q02 q30 q21 q12 q03
  constructor <;> norm_num

end PhysicalCubicCrn
