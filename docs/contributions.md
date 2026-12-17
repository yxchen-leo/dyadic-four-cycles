# Contributions and prior work

## Provenance

The comparison uses [OpenAI's source tree](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI) at `0a7d702ba75db81ba09de7600adeefcd637588c1` and [the readable edition](https://github.com/AndrewVSutherland/alpoge-anon-claude/tree/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14) at `91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14`. This release preserves the source revisions used to state the comparison.

* The comparison is motivated by the [question on MathOverflow](https://mathoverflow.net/questions/519718). It concerns a particular obstruction shared by two projects.
* Levent Alpöge, an anonymous collaborator and Claude supplied one side. Andrew V. Sutherland edited the [readable distribution](https://math.mit.edu/~drew/alpoge-anon-claude/). The five [target declarations](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L11-L30) appear in [CycleStatements.lean](../lean/CycleStatements.lean) with different imports. See the [original notice](../lean/ALPOGE-NOTICE.txt).
* OpenAI supplied the other side, including [PatchCrossing.lean](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean#L28-L81) and the [modular approximation theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L2030-L2064). The 119 files under [lean/upstream/OAI](../lean/upstream/OAI) are an unmodified Apache-2.0 dependency closure. [The inventory](../verification/upstream.json) gives the Git blob hashes. The [target comparison](../verification/provenance.json) records the other source.

This manuscript supplies the explicit conversion of the two statements, the applications with the displayed quantifiers, the placement optimizations and the results on coefficient sizes and fixed widths. The existing arithmetic tensor geometry, original obstruction and upstream proof system remain the work of their respective authors. The paper does not purport to settle the comparison of the full theories.

See [the paper's bibliography](../paper/references.tex) for publication details. A literature comparison can identify predecessors and overlap. It cannot exclude every unpublished or independent proof.

## Authorship and tools

Chen Yanxi is the named author and repository maintainer. OpenAI Codex contributed substantially to conversion arguments, geometric estimates, constructions, Lean development, computation, checking and writing. The earlier project record identifies gpt-6.3-astra. The standalone edition used OpenAI Codex (GPT-6).

The source comparison, proof examination and reproduction checks for this release were assisted by Codex. The mathematical claims beyond the [formal coverage](theorem-map.md) depend on the written proofs and remain subject to scholarly scrutiny.

The build script adapts the author's [earlier implementation](https://github.com/yxchen-leo/planar-cosine-sums/tree/v1.1.0). Mathlib and Lean are external dependencies. The [software notice](../NOTICE) and [paper rights statement](../paper/RIGHTS.md) describe the terms of reuse.
