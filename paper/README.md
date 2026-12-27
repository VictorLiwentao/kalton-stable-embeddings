# Stable metrics on separable reflexive Banach spaces

[Paper (PDF)](paper.pdf) · [Source](paper.tex) · [Lean project](../VERIFICATION.md) · [Axiom report](../verification/audit.log) · [Nanoda report](../verification/nanoda.log) · [Original question](target.json) · [BibTeX](../citation.bib)

**First draft December 25, 2026 · Revised December 27, 2026.** Theorem A constructs a stable metric on every separable reflexive Banach space with distortion at most three. Its second part shows that every smaller constant fails, even on the closed unit ball of a suitable renorming of real ℓ².

Kalton's [Problems 6.1 and 6.2, p. 412](https://kaltonmemorial.missouri.edu/assets/docs/qjm2007.pdf#page=20) concern embeddings into stable metric spaces. The result answers Problem 6.1 for separable spaces and Problem 6.2 in full. Theorem 2.1 of the same paper goes in the reverse direction. The [archived question](target.json) was ranked 418 in [ProofAtlas v36, status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). That number is specific to the edition.

## The two formal statements

* [Kalton.embedding](../Kalton/Scalars.lean#L42) gives the embedding on the entire space, for real and complex scalars.
* [Kalton.optimal](../Kalton/Sharp.lean#L159) rules out every distortion below three even on the closed unit ball of one real space isomorphic to ℓ².

[Build instructions](../VERIFICATION.md#reproduce) · [Kernel replay](../verification/replay.log) · [Checksums](../SHA256SUMS)

## Where the main arguments are

**[The final metric, pp. 4–6](paper.tex#L338).** The finite metrics in (2.6) still use the original norm distance, which can fail to be stable. Proposition 2.2 bounds the final metric above and below by two stable expressions for every finite prefix of the construction. Formula (2.8) computes the width of the resulting interval. The weak limits of the two sequences give (2.4), so the width after taking the iterated limits tends to zero.

**[Finite stages, p. 6](paper.tex#L423).** Section 2.3 bounds the approximation error using the nearest anchor and shows when the finite construction already gives the exact distance for a fixed pair. This estimate has a written proof.

**[The dual covers, pp. 7–8](paper.tex#L479).** The proof needs approximation in two different senses. Small weak-star diameter controls the error at each fixed vector. In Lemma 3.1 the representative meets the longest consistent initial list of closed-ball conditions. This gives convergence in dual norm for every sequence of cells containing a fixed functional. The two cases of [Lemma 3.2](paper.tex#L559) explain why a refinement has to preserve a representative as well as cover every point of its parent.

**[The moving minimum, pp. 9–10](paper.tex#L632).** The example before Lemma 4.1 shows why convergence at each fixed level is insufficient. A single weak-star limit of norming functionals gives (4.3) at every level. Inequality (4.4) then bounds the whole tail on one large set. Only finitely many earlier levels remain.

**[Sharpness, pp. 10–11](paper.tex#L714).** Figure 1 displays the distance matrix. The signed coordinate test in the graph norm starts at −1/2 and gains one for each matching index. A simultaneous match is possible precisely above the diagonal. Thus the two orders give 3/2 and 1/2. For a map into a stable space with bounds c and C, the common limit must be at least 3c/2 and at most C/2.

**[Formal scope, pp. 12–13](paper.tex#L880).** Section 6 and the [proof map](../VERIFICATION.md#proof-map) compare the construction with Lean. Both parts of Theorem A are verified. [Corollary 5.1](paper.tex#L805) on coarse and uniform embeddings and [Corollary 5.2](paper.tex#L846) on cut stability use published results and have written proofs only. The latter applies to nonseparable spaces because each pair of maps has countable range.

## Prior work and scope of the search

* [Kalton (2007)](https://doi.org/10.1093/qmath/ham018), [Baudier (2022), Problem 3](https://arxiv.org/abs/1409.7738) and [Baudier–Lancien, Chapter 11, Problems 31 and 32](https://arxiv.org/abs/2512.00817v1) state the questions.
* [Baudier–Schlumprecht–Zsák](https://arxiv.org/abs/2309.11391) prove an iterated comparison for the original metric (Theorem 13, factor five in v1). This is weaker than constructing one bi-Lipschitz metric with exact equality of the limits. [Baudier–Lancien (2015)](https://arxiv.org/abs/1503.06089) strengthen the embedding in the reverse direction.
* [Ben Yaacov–Berenstein–Ferri](https://arxiv.org/abs/0901.1003) treat translation-invariant metrics in group representations. [Braga–Swift](https://arxiv.org/abs/1704.04468) require a superstable Banach target.
* Searches on December 25, 2026 included combinations of Kalton, reflexive, stable metric spaces, upper stability, cut stability, uniform and coarse embedding in arXiv, Crossref, DataCite, Hexagon and available citation records for Kalton's paper. I found no previous proof of the full statement in those sources. Search coverage is incomplete. This is a research draft, with no external review or priority certification claimed.

## Reproduction

Run `pdflatex -no-shell-escape paper.tex` twice in this directory. The bibliography and TikZ figure are embedded in the source. To check the repository hashes and rebuild in a temporary directory, run `python3 verify_papers.py` from the repository root.

The [contributions statement](paper.pdf#page=13) describes the roles of Wentao Li, GPT-6.3 Astra and Claude Opus 5.6. Codex contributed the estimates in Section 2.3.

[First PDF](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/58ba164a6d6ac74e9b02578580cd054e7a10213e/paper/paper.pdf) · [First source](https://github.com/VictorLiwentao/kalton-stable-embeddings/blob/58ba164a6d6ac74e9b02578580cd054e7a10213e/paper/paper.tex) · [Version history](../README.md#version-history)
