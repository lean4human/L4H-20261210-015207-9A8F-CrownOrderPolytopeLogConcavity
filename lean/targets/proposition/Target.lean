import Mathlib

/-- The odd labels of the paper are represented by even indices. -/
def CrownOrderPolytopeTarget.crownRelation (n : ℕ) (i j : Fin (2 * n)) : Prop :=
  i.val % 2 = 0 ∧
    (j.val = (i.val + 1) % (2 * n) ∨ j.val = (i.val + (2 * n) - 1) % (2 * n))

def CrownOrderPolytopeTarget.crownOrderPolytope (n : ℕ) : Set (Fin (2 * n) → ℝ) :=
  {x | (∀ i, 0 ≤ x i ∧ x i ≤ 1) ∧
    ∀ i j, CrownOrderPolytopeTarget.crownRelation n i j → x i ≤ x j}

abbrev CrownOrderPolytopeTarget.CrownExposedFace (n : ℕ) :=
  {F : Set (Fin (2 * n) → ℝ) //
    IsExposed ℝ (CrownOrderPolytopeTarget.crownOrderPolytope n) F}

/-- Count nonempty geometric faces by affine dimension. -/
noncomputable def CrownOrderPolytopeTarget.crownGeometricFaceCount (n d : ℕ) : ℕ :=
  Nat.card {F : CrownOrderPolytopeTarget.CrownExposedFace n // F.val.Nonempty ∧
    Module.finrank ℝ (affineSpan ℝ F.val).direction = d}

/-- Index zero counts the empty face. The last index counts the whole polytope. -/
noncomputable def CrownOrderPolytopeTarget.crownGeometricFVector (n : ℕ) :
    Fin (2 * n + 2) → ℕ := fun k =>
  if k.val = 0 then 1 else CrownOrderPolytopeTarget.crownGeometricFaceCount n (k.val - 1)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 0 < n) (k : ℕ) (hk : 0 < k) (hkn : k < 2 * n + 1),
    CrownOrderPolytopeTarget.crownGeometricFVector n ⟨k - 1, by omega⟩ *
      CrownOrderPolytopeTarget.crownGeometricFVector n ⟨k + 1, by omega⟩ ≤
      CrownOrderPolytopeTarget.crownGeometricFVector n ⟨k, by omega⟩ ^ 2
