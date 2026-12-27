module
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Stable metrics on separable reflexive Banach spaces

A metric space is stable when, for bounded sequences `x` and `y`, the iterated limits of
`dist (x i) (y j)` along two ultrafilters agree in both orders. Kalton (*Coarse and uniform
embeddings into reflexive spaces*, 2007) asked in Problem 6.1 whether every (separable) reflexive
Banach space embeds coarsely, or uniformly, into a stable metric space. Problem 6.2 asks for a
uniform embedding of the unit ball of a separable reflexive space.

* `stable_embedding`: every separable reflexive space, real or complex, has a bijection onto a
  stable metric space that multiplies each distance by a factor between `1/3` and `1`. This one map
  is a coarse embedding and a uniform embedding.
* `sharp_distortion`: the factor three is optimal. For one real space isomorphic to `ℓ²`, every
  embedding of the closed unit ball into a stable metric space has distortion at least three.

Reflexivity is stated as surjectivity of the canonical map into the bidual.
-/

@[expose] public noncomputable section
namespace Kalton
open Filter NormedSpace TopologicalSpace

universe u v

/-- A metric space is **stable** if for all bounded sequences `x`, `y` and all ultrafilters `U`,
`V` on the natural numbers, `lim_{i,U} lim_{j,V} d(x i, y j) = lim_{j,V} lim_{i,U} d(x i, y j)`.
All these limits exist, because the distances are bounded. Principal ultrafilters are included. For
them the equality is automatic. -/
def Stable (Y : Type*) [MetricSpace Y] : Prop :=
  ∀ (x y : ℕ → Y), Bornology.IsBounded (Set.range x) → Bornology.IsBounded (Set.range y) →
    ∀ U V : Ultrafilter ℕ,
    limUnder U.toFilter (fun i => limUnder V.toFilter (fun j => dist (x i) (y j))) =
    limUnder V.toFilter (fun j => limUnder U.toFilter (fun i => dist (x i) (y j)))

/-- A map `f` between metric spaces is a **coarse embedding** if there are nondecreasing functions
`ρ` and `ω` with `ρ(t) → ∞` as `t → ∞` and `ρ(d(x, y)) ≤ d(f x, f y) ≤ ω(d(x, y))` for all
`x`, `y`. -/
def Coarse {X Y : Type*} [MetricSpace X] [MetricSpace Y] (f : X → Y) : Prop :=
  ∃ ρ ω : ℝ → ℝ, Monotone ρ ∧ Monotone ω ∧ Tendsto ρ atTop atTop ∧
    ∀ x y, ρ (dist x y) ≤ dist (f x) (f y) ∧ dist (f x) (f y) ≤ ω (dist x y)

/-- **Embedding with distortion at most three.** Let `X` be a separable normed space over `ℝ` or
`ℂ` that is reflexive, so the canonical map into the bidual is surjective. Then there are a stable
metric space `Y` and a bijection `e : X → Y` with
`‖x - y‖ / 3 ≤ d(e x, e y) ≤ ‖x - y‖` for all `x`, `y`. The map `e` is a coarse embedding and a
uniform embedding of `X`, and it restricts to a uniform embedding of the closed unit ball. -/
theorem stable_embedding {𝕜 : Type v} [RCLike 𝕜] {X : Type u} [NormedAddCommGroup X]
    [NormedSpace 𝕜 X] [SeparableSpace X]
    (hX : Function.Surjective (inclusionInDoubleDual 𝕜 X)) :
    ∃ (Y : Type u) (_ : MetricSpace Y) (e : X ≃ Y), Stable Y ∧
      (∀ x y, dist x y / 3 ≤ dist (e x) (e y) ∧ dist (e x) (e y) ≤ dist x y) ∧
      Coarse e ∧ IsUniformEmbedding e ∧
      IsUniformEmbedding (fun x : Metric.closedBall (0 : X) 1 => e x) := by
  sorry

/-- **The constant three is optimal.** There is a real Banach space `X`, separable, reflexive and
linearly homeomorphic to the space `ℓ²` of square-summable real sequences, with the following
property. If `f` is any map from the closed unit ball of `X` to a stable metric space with
`c ‖x - y‖ ≤ d(f x, f y) ≤ C ‖x - y‖` for all `x`, `y` and constants `c, C > 0`, then
`C / c ≥ 3`. The map `f` need not be linear or surjective. -/
theorem sharp_distortion :
    ∃ (X : Type) (_ : NormedAddCommGroup X) (_ : NormedSpace ℝ X),
      CompleteSpace X ∧ SeparableSpace X ∧
      Function.Surjective (inclusionInDoubleDual ℝ X) ∧
      Nonempty (lp (fun _ : ℕ => ℝ) 2 ≃L[ℝ] X) ∧
      ∀ (Y : Type v) (_ : MetricSpace Y), Stable Y →
        ∀ (f : Metric.closedBall (0 : X) 1 → Y) (c C : ℝ), 0 < c → 0 < C →
          (∀ x y, c * dist x y ≤ dist (f x) (f y) ∧ dist (f x) (f y) ≤ C * dist x y) →
          3 * c ≤ C := by
  sorry

end Kalton
