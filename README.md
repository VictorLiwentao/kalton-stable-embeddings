# Stable metrics on separable reflexive Banach spaces

**Wentao Li and ChatGPT (OpenAI)** · December 25, 2026

[Paper](paper/paper.pdf) · [LaTeX](paper/paper.tex) · [Lean proof](Kalton.lean) · [Paper-to-Lean guide](VERIFICATION.md#proof-map) · [BibTeX](citation.bib)

[Kalton’s Problems 6.1 and 6.2](https://kaltonmemorial.missouri.edu/assets/docs/qjm2007.pdf#page=20) ask about embeddings of separable reflexive Banach spaces into stable metric spaces. Stability means that, on bounded sequences, taking the two ultralimits of the distance in either order gives the same answer.

**Theorem A.** Every separable reflexive Banach space $X$ admits a stable metric $D$ on the same set with

$$
\frac{1}{3}\lVert x-y\rVert \le D(x,y) \le \lVert x-y\rVert
\qquad (x,y\in X).
$$

Thus the identity is both a coarse embedding and a uniform embedding. **The factor three is sharp.** Even the closed unit ball of one real space isomorphic to $\ell_2$ requires distortion at least three in every stable target.

## Proof in Lean 4

| Statement | Declaration |
|---|---|
| Embedding on the entire space, real or complex | [Kalton.embedding](Kalton/Scalars.lean#L42) |
| Lower bound on distortion | [Kalton.optimal](Kalton/Sharp.lean#L159) |
| Stability and coarse control | [Definitions](Kalton/Embedding.lean) |

The Lean development covers both parts of Theorem A. The paper also gives two corollaries using earlier literature. Those corollaries have written proofs only.

### Reproduce the checks

With Git and [elan](https://github.com/leanprover/elan) installed, run these commands from the repository root.

```sh
lake exe cache get
bash verify.sh
```

The project pins Lean 4.35.0 and [Mathlib](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). The script builds the library, reports the axioms and replays the modules with Lean's kernel. For an additional check using Nanoda, see the [verification guide](VERIFICATION.md).

[Axiom report](verification/audit.log) · [Kernel replay](verification/replay.log) · [Nanoda report](verification/nanoda.log) · [Reading guide and sources](paper/README.md)

Run `python3 verify_papers.py` to check the file hashes and rebuild the PDF with pdfLaTeX in a temporary directory.

## Citation and provenance

Wentao Li initiated the investigation. ChatGPT (OpenAI) developed the argument, manuscript and Lean proof. The [original research folder](https://github.com/VictorLiwentao/math/tree/3014660faffd5ef26af34408e6f96e67d16ed330/docs/research-notes/kalton-stability) preserves the earlier layout and the manuscript date.

[Original problem record](paper/target.json) · [Research catalogue](https://github.com/VictorLiwentao/math) · [Apache 2.0](LICENSE)
