import Mathlib

/-- The mass series of a geometric count on ℕ, with continuation probability y. -/
noncomputable def DeSalvoGeometricSum.geomLaw (y : ℝ) : PowerSeries ℝ :=
  PowerSeries.mk fun n : ℕ => (1 - y) * y ^ n

/-- Multiplying the mass series convolves the independent count laws. -/
noncomputable def DeSalvoGeometricSum.countLaw {c : ℕ} (y : Fin c → ℝ) : PowerSeries ℝ :=
  Finset.prod Finset.univ (fun j : Fin c => DeSalvoGeometricSum.geomLaw (y j))

noncomputable def DeSalvoGeometricSum.nb (c : ℕ) (w : ℝ) : PowerSeries ℝ :=
  DeSalvoGeometricSum.geomLaw w ^ c

noncomputable def DeSalvoGeometricSum.mean {c : ℕ} (y : Fin c → ℝ) : ℝ :=
  Finset.sum Finset.univ (fun j : Fin c => y j) / (c : ℝ)

noncomputable def DeSalvoGeometricSum.spread {c : ℕ} (y : Fin c → ℝ) (r : ℕ) : ℝ :=
  Finset.sum Finset.univ (fun j : Fin c => |y j - DeSalvoGeometricSum.mean y| ^ r)

/-- The mass series of a count obtained by adding two to an NB(c + 2, w) count. -/
noncomputable def DeSalvoGeometricSum.shiftedNB (c : ℕ) (w : ℝ) : PowerSeries ℝ :=
  PowerSeries.X ^ 2 * DeSalvoGeometricSum.nb (c + 2) w

/-- The signed quadratic correction has total mass zero on the stated domain. -/
noncomputable def DeSalvoGeometricSum.correction {c : ℕ} (y : Fin c → ℝ) : PowerSeries ℝ :=
  let w := DeSalvoGeometricSum.mean y
  PowerSeries.C (DeSalvoGeometricSum.spread y 2 / (2 * (1 - w) ^ 2)) *
    (DeSalvoGeometricSum.shiftedNB c w - DeSalvoGeometricSum.nb c w)

/-- Half the sum of absolute coefficient differences, also for signed masses. -/
noncomputable def DeSalvoGeometricSum.tv (p q : PowerSeries ℝ) : ℝ :=
  (tsum fun n : ℕ => |PowerSeries.coeff n p - PowerSeries.coeff n q|) / 2

/-- DeSalvo, Open Problem 2, with an explicit quadratic correction and bound. -/
def wishpool_target_prop : Prop :=
  ∀ (c : ℕ) (y : Fin c → ℝ), 0 < c →
    (∀ j : Fin c, 0 < y j) → (∀ j : Fin c, y j < 1) →
      let w := DeSalvoGeometricSum.mean y
      DeSalvoGeometricSum.tv (DeSalvoGeometricSum.countLaw y)
        (DeSalvoGeometricSum.nb c w + DeSalvoGeometricSum.correction y) ≤
        (9 / (2 * (1 - w) ^ 2)) * DeSalvoGeometricSum.spread y 2
