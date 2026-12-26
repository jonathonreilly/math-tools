---
name: Random subspace retention and orthogonal cell tags
does: Detect a representation by a random plane and bound its surviving mass using orthogonal slot labels.
use_when: A tensor has low highest-weight tails but distinct, possibly entangled, site labels.
kind: bound
field: Schur–Weyl theory
status: proved
checked: Checked the Weyl dimension ratio, projection compression and factorial for exceptional slots (Codex, by hand)
source: OpenAI 238 [§4, plane retention and cell-tag compression](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Random-subspace-tests-and-trace-smoothing-for-coordinate-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in a graded version. CHECKED ordinary specialization. Let $D=\mathbb C^H$, $1\le r\le H$, $n\ge1$. For a Haar random complex $r$-plane $V$, let $T_V$ project in $D^{\otimes n}$ onto at most $L$ slots in $V^\perp$, $0\le L\le n$. On the full Schur–Weyl sector $\lambda\vdash n$ of height at most $H$ with $\sum_{i>r}\lambda_i\le L$,

$$
 E T_V\succeq(n+H)^{-rH}P_\lambda .
$$

Separately, in any finite-dimensional complex slot space let $e$ be a unit tensor in $D_1\otimes\cdots\otimes D_n$ for pairwise orthogonal subspaces $D_i$. Write $P_*$ for symmetrization and $\Delta$ for the test that at most $T<n$ slots lie outside a fixed subspace $W_0$ of dimension $w>0$. Then
$$
 \|P_*\Delta e\|^2\le
 \left(\sum_{t=0}^T\binom nt\right)^2
 \max_{0\le t\le T}\frac{\binom{w+n-t-1}{n-t}}{t!(n-t)^{n-t}} .
$$

## Why it works

CHECKED. In a reference plane the highest-weight vector passes, as does its $U(H-r)$ module because complement count is central there. Its dimension divided by the full one cancels all factors of Weyl's product with both indices $>r$. At most $rH$ factors of size $\le n+H$ remain downstairs. Averaging gives this fraction on every copy.

Fix the $t$ exceptions. Full symmetrization is dominated by separate symmetrizations. Drop the common complement projection on the exceptional slots since it commutes with their symmetrizer. On the original exceptional tags compression kills every permutation except identity, costing $1/t!$. On the $m=n-t$ others resolve the symmetric projection on $W_0$ into unit powers $z^{\otimes m}$ averaged over its sphere, times its dimension. Compression costs $\prod\|P_{D_i}z\|^2\le m^{-m}$ by orthogonality. Sum assignments by the triangle inequality. Entanglement is allowed.

PROVED application. Row and column labels combine into mutually orthogonal cell labels. Two independent tests retain the shared sector, and the number of surviving odd slots is bounded by the odd dimension by antisymmetry. The ordinary compression then bounds the overlap.

## Limits

ARGUED. The retention and compression estimates concern different projections. Combining them requires the invariant tensor implementing the overlap and its normalization. I did not audit the full graded identification or the final large-size thresholds. The useful range needs few exceptions and a small tested dimension. The preliminary pointwise smoothing input is CITED from the routing manuscript.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open. Test whether distinct spatial tags survive the gauge projection for a finite boundary tensor while its low-energy components lie in low-dimensional spin subspaces. If tags must be introduced by enlarging the physical trace by a factorial, account for that first. No such representation has been established.
