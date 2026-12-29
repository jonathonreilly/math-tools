---
name: Counting a missing kernel by recovery of escaping profiles
does: Determines an unknown nullity from a graded index and two directions of profile convergence.
use_when: A Fredholm deformation loses compactness at its limiting parameter, but all escaping null channels are known.
kind: counting
field: Supersymmetric spectral theory
status: proved
checked: CHECKED by Codex by deriving a gap from the odd block and checking both dimension inequalities. Index localization and all BFSS symmetries not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-unique-threshold-bound-state-of-the-SU-N-BFSS-model-September-24-2026/paper.pdf §3 and §7, parity, recovery and final induction
found: 2026-12-28
---

## Statement

PROVED in the paper's setting. Here is the abstract implication used there. For \(h\to\infty\) let \(D_h\) be odd self-adjoint Fredholm operators on graded Hilbert spaces with chiral index \(p=\dim\ker D_h^+-\dim\ker D_h^-\) fixed, \(D_h^+\) acting from even to odd. Assume the following.

1. Every finite orthonormal list with each charge norm \(\|D_hv_h\|\to0\) has a joint subsequence of profiles preserving its Gram matrix and parity in a purely even space \(K\oplus E\), \(\dim E=e<\infty\). This holds along arbitrary sequences.
2. Every finite orthonormal list in \(K\), together with a basis orthonormal in \(E\), has joint recovery vectors in the graph domains with Gram matrices tending to identity and charge norms tending to zero.

Then \(\dim K=p-e\) and eventually \(\dim\ker D_h=p\), with a uniform positive lower bound on the singular values off that kernel.

## Why it works

CHECKED. Failure of a uniform lower bound on odd vectors gives a unit odd null sequence with nowhere to go. Thus \(D_h^-\) is bounded below, and the polar decomposition of \(D_h^+\) carries the same lower bound back to the even orthogonal complement of its kernel. For the full kernel projection \(P_h\) this yields \(\|(1-P_h)v\|\le C\|D_hv\|\). The index now counts the entire kernel. Extraction of a \(p\)-frame gives \(p\le e+\dim K\). Projection of the recovered \(m+e\) vectors changes each by \(o(1)\), preserving independence for large \(h\). Thus \(m+e\le p\) for every finite \(m\le\dim K\).

PROVED in the manuscript. Massive minimum orbits give the partition number \(p(N)\) on a specified invariant subspace. The fast vacuum, equal-block permutation action and one massive center ground state give one even line per proper partition by induction. Subtract \(p(N)-1\) to obtain one whole-block line.

## Limits

Both directions matter. Pairwise extraction on different subsequences does not preserve a frame. A graded index alone misses cancelling pairs. The uniform gap belongs to the deformation in its own normalization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use for pure Wilson theory. Artificially grading \(H^{1/2}\) by doubling gives identical kernels in both parities and index zero. Failed for that construction.
- Threshold states in supersymmetric matrix models for other gauge groups — ARGUED, open. Test the evenness of the internal lines under their normalizers before counting partitions.
