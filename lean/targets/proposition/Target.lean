import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Matrix.Mul

open scoped BigOperators Matrix

/-- Matrices on the spin-word basis, where site values 0 and 1 denote up and down. -/
abbrev PronkoFredkin.Operator (N : ℕ) := Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ

def PronkoFredkin.sigmaPlus : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 0, 0]

def PronkoFredkin.sigmaMinus : Matrix (Fin 2) (Fin 2) ℂ := !![0, 0; 1, 0]

/-- The Kronecker product of the one-site matrices in site order. -/
def PronkoFredkin.tensor (N : ℕ) (f : Fin N → Matrix (Fin 2) (Fin 2) ℂ) :
    PronkoFredkin.Operator N :=
  fun y x => ∏ i, f i (y i) (x i)

/-- Apply a matrix at site j and the identity at every other site. -/
def PronkoFredkin.site (N : ℕ) (j : Fin N) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    PronkoFredkin.Operator N :=
  PronkoFredkin.tensor N fun i => if i = j then a else 1

/-- In the paper's exponent convention, index r represents the integer r - 1. -/
def PronkoFredkin.sigmaPow : Fin 3 → Matrix (Fin 2) (Fin 2) ℂ
  | 0 => PronkoFredkin.sigmaMinus
  | 1 => 1
  | 2 => PronkoFredkin.sigmaPlus

/-- The matrices Σ⁺ and Σ⁻ of equation (3.1) are Sigma N 1 and Sigma N (-1). -/
def PronkoFredkin.Sigma (N : ℕ) (ε : ℤ) : PronkoFredkin.Operator N :=
  ∑ r ∈ (Finset.univ : Finset (Fin N → Fin 3)).filter
      (fun r => (∑ i, (((r i : ℕ) : ℤ) - 1)) = ε),
    PronkoFredkin.tensor N fun i => PronkoFredkin.sigmaPow (r i)

/-- The total raising operator of §2.1. -/
def PronkoFredkin.totalPlus (N : ℕ) : PronkoFredkin.Operator N :=
  ∑ j, PronkoFredkin.site N j PronkoFredkin.sigmaPlus

/-- The total lowering operator of §2.1. -/
def PronkoFredkin.totalMinus (N : ℕ) : PronkoFredkin.Operator N :=
  ∑ j, PronkoFredkin.site N j PronkoFredkin.sigmaMinus

/-- The anti-adjoint action is the anticommutator. -/
def PronkoFredkin.antiAd {N : ℕ} (a b : PronkoFredkin.Operator N) :
    PronkoFredkin.Operator N :=
  a * b + b * a

/-- Pronko's Conjecture 2. The printed summand k is indexed here by k - 1. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∃ γ : Fin ((N + 1) / 2) → ℂ,
    PronkoFredkin.Sigma N 1 =
      ∑ k, γ k • (fun X => PronkoFredkin.antiAd (PronkoFredkin.totalPlus N)
        (PronkoFredkin.antiAd (PronkoFredkin.totalMinus N) X))^[k] (PronkoFredkin.totalPlus N) ∧
    PronkoFredkin.Sigma N (-1) =
      ∑ k, γ k • (fun X => PronkoFredkin.antiAd (PronkoFredkin.totalMinus N)
        (PronkoFredkin.antiAd (PronkoFredkin.totalPlus N) X))^[k] (PronkoFredkin.totalMinus N)
