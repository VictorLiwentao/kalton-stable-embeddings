# Stable metrics on separable reflexive Banach spaces with sharp distortion three

**Wentao Li** · First draft December 25, 2026 · Revised December 27, 2026

[Paper](paper/paper.pdf) · [LaTeX](paper/paper.tex) · [Lean proof](Kalton.lean) · [Paper-to-Lean guide](VERIFICATION.md#proof-map) · [BibTeX](citation.bib) · [Version history](#version-history)

[Kalton’s Problems 6.1 and 6.2](https://kaltonmemorial.missouri.edu/assets/docs/qjm2007.pdf#page=20) ask about embeddings of reflexive Banach spaces and their unit balls into stable metric spaces. A metric is stable when, for every pair of bounded sequences, the two iterated ultralimits of their distances agree.

**Theorem A.** Every separable reflexive Banach space $X$ admits a stable metric $D$ on the same set with

$$
\frac{1}{3}\lVert x-y\rVert \le D(x,y) \le \lVert x-y\rVert
\qquad (x,y\in X).
$$

Thus the identity is both a coarse embedding and a uniform embedding. **The factor three is sharp.** Even the closed unit ball of one real space isomorphic to $\ell_2$ requires distortion at least three in every stable target.

This answers the separable case of Problem 6.1 and all of Problem 6.2. The construction does not require a basis or a translation-invariant metric.

## Reading the proof

* [Pages 4–6](paper/paper.tex#L272) explain why the two orders of limits are forced into the same shrinking intervals.
* [Pages 8–10](paper/paper.tex#L596) show how one functional controls the error even when the minimizing level changes with the input.
* [Pages 10–11](paper/paper.tex#L714) give the sharp example. The rows of its distance matrix tend to 3/2 and the columns to 1/2.

## Proof in Lean 4

| Statement | Declaration |
|---|---|
| Embedding on the entire space, real or complex | [Kalton.embedding](Kalton/Scalars.lean#L42) |
| Lower bound on distortion | [Kalton.optimal](Kalton/Sharp.lean#L159) |
| Stability and coarse control | [Definitions](Kalton/Embedding.lean) |

[Challenge.lean](Challenge.lean) states both parts of Theorem A using only Mathlib. [Solution.lean](Solution.lean) proves these statements from the library, and [formalization.yaml](formalization.yaml) records the scope, sources and authorship.

The Lean development covers both parts of Theorem A. The [finite-stage estimates](paper/paper.tex#L423) and Corollaries 5.1 and 5.2 have written proofs. [Section 6](paper/paper.pdf#page=12) links the embedding and the lower bound to their Lean declarations.

### Reproduce the checks

With Git and [elan](https://github.com/leanprover/elan) installed, run these commands from the repository root.

```sh
lake exe cache get
bash verify.sh
```

The project pins Lean 4.35.0 and [Mathlib](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). The script builds the library, reports the axioms and replays the modules with Lean's kernel. For an additional check using Nanoda, see the [verification guide](VERIFICATION.md).

[Axiom report](verification/audit.log) · [Kernel replay](verification/replay.log) · [Nanoda report](verification/nanoda.log) · [Reading guide and sources](paper/README.md)

Run `python3 verify_papers.py` to check the file hashes and rebuild the PDF with pdfLaTeX in a temporary directory.

<a id="manuscript-history"></a>

## Version history

| Date | Version | Files |
|---|---|---|
| Dec 27, 2026 | **Revised Hexagon edition** · [Dual covers](paper/paper.pdf#page=7), [moving minimum](paper/paper.pdf#page=9) and [contributions](paper/paper.pdf#page=13) | [PDF](paper/paper.pdf) · [LaTeX](paper/paper.tex) |
| Dec 27, 2026 | [Section 2.3](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/77aead3bcb4a653b92b00c54e7387a5fda8f71de/paper/paper.pdf#page=6) gives an error bound and an exact stabilization criterion | [PDF](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/77aead3bcb4a653b92b00c54e7387a5fda8f71de/paper/paper.pdf) · [LaTeX](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/77aead3bcb4a653b92b00c54e7387a5fda8f71de/paper/paper.tex) |
| Dec 26, 2026 | Expanded proofs, distance matrix and comparison with Lean | [PDF](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/2f770d23bc73fb9130fec33d8a49e2888d9c8df4/paper/paper.pdf) · [LaTeX](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/2f770d23bc73fb9130fec33d8a49e2888d9c8df4/paper/paper.tex) |
| Dec 25, 2026 | First draft | [PDF](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/58ba164a6d6ac74e9b02578580cd054e7a10213e/paper/paper.pdf) · [LaTeX](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/58ba164a6d6ac74e9b02578580cd054e7a10213e/paper/paper.tex) |

## Citation and provenance

Wentao Li initiated the project and compared the main statements with their Lean formalizations. ChatGPT (OpenAI) developed the proofs, wrote the paper and formalized Theorem A. Codex (OpenAI) revised the paper and proved the estimates in Section 2.3. Claude Opus 5.6 (Anthropic) prepared the standalone statements and audited the formalization. The [original research folder](https://github.com/VictorLiwentao/math/tree/3014660faffd5ef26af34408e6f96e67d16ed330/docs/research-notes/kalton-stability) preserves the earlier layout and the manuscript date.

[Original problem record](paper/target.json) · [Research catalogue](https://github.com/VictorLiwentao/math) · [Apache 2.0](LICENSE)
