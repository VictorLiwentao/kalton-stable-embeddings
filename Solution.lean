module
public import Kalton

/-!
# Stable metrics on separable reflexive Banach spaces

The two statements agree with `Challenge.lean`. The definitions `Kalton.Stable` and
`Kalton.Coarse` come from the library module `Kalton.Embedding`.
-/

@[expose] public noncomputable section
namespace Kalton
open Filter NormedSpace TopologicalSpace

universe u v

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
  obtain ⟨Y, m, e, hs, hd, _, _, hc, hu, hb⟩ := embedding hX
  exact ⟨Y, m, e, hs, hd, hc, hu, hb⟩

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
          3 * c ≤ C :=
  optimal

end Kalton
