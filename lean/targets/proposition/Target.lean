import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Field.ZMod

open scoped BigOperators

/-- Nonempty affine parts, disjoint from one another, covering exactly the nonzero vectors. -/
def HeimendahlHeinrichGrossFlag.isAffinePartition (p n : ℕ) [Fact p.Prime]
    (parts : Finset (AffineSubspace (ZMod p) (Fin n → ZMod p))) : Prop :=
  (∀ k ∈ parts, (k : Set (Fin n → ZMod p)).Nonempty) ∧
  (∀ k ∈ parts, ∀ l ∈ parts, k ≠ l →
    Disjoint (k : Set (Fin n → ZMod p)) (l : Set (Fin n → ZMod p))) ∧
  ∀ v : Fin n → ZMod p, v ≠ 0 ↔ ∃ k ∈ parts, v ∈ k

/-- The objective in the affine partition problem. -/
noncomputable def HeimendahlHeinrichGrossFlag.sqSum {p n : ℕ} [Fact p.Prime]
    (parts : Finset (AffineSubspace (ZMod p) (Fin n → ZMod p))) : ℕ :=
  ∑ k ∈ parts, Nat.card k ^ 2

/-- A coordinate cell with all earlier coordinates zero. -/
def HeimendahlHeinrichGrossFlag.flagCell (p n : ℕ) [Fact p.Prime] (i : Fin n) (x : ZMod p) :
    AffineSubspace (ZMod p) (Fin n → ZMod p) where
  carrier := {v | (∀ j < i, v j = 0) ∧ v i = x}
  smul_vsub_vadd_mem' c a b d ha hb hd := by
    constructor
    · intro j hj
      change c * (a j - b j) + d j = 0
      rw [ha.1 j hj, hb.1 j hj, hd.1 j hj]
      simp
    · change c * (a i - b i) + d i = x
      rw [ha.2, hb.2, hd.2]
      simp

/-- All flag cells with nonzero distinguished coordinate. -/
noncomputable def HeimendahlHeinrichGrossFlag.flagPartition (p n : ℕ) [Fact p.Prime] :
    Finset (AffineSubspace (ZMod p) (Fin n → ZMod p)) := by
  classical
  exact Finset.univ.image
    (fun a : Fin n × {x : ZMod p // x ≠ 0} => HeimendahlHeinrichGrossFlag.flagCell p n a.1 a.2.1)

/-- The value of the flag partition, with dimensions in increasing order. -/
def HeimendahlHeinrichGrossFlag.flagValue (p n : ℕ) : ℕ := ∑ k ∈ Finset.range n, (p - 1) * p ^ (2 * k)

/-- The flag partition attains the maximum over every affine partition of the punctured space. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ),
    HeimendahlHeinrichGrossFlag.isAffinePartition p n (HeimendahlHeinrichGrossFlag.flagPartition p n) ∧
    HeimendahlHeinrichGrossFlag.sqSum (HeimendahlHeinrichGrossFlag.flagPartition p n) = HeimendahlHeinrichGrossFlag.flagValue p n ∧
    ∀ parts, HeimendahlHeinrichGrossFlag.isAffinePartition p n parts → HeimendahlHeinrichGrossFlag.sqSum parts ≤ HeimendahlHeinrichGrossFlag.flagValue p n
