---
name: Subtract the closed prefix before differentiating path weights
does: Bound a weighted divergence of run maxima by a triangular sum of future oscillations without dividing by transition probabilities.
use_when: A law on changing labels depends on position, and old extrema are much larger than the local variation.
kind: multiscale
field: Real analysis
status: proved
checked: CHECKED by Codex, both cases at a switch, zero entries and the geometric sum
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Endpoint-Gradient-Bound-for-the-Centered-Disk-Maximal-Operator-September-26-2026/article.pdf §§4–5, finite-state label law and cancellation after a fixed prefix
found: 2026-12-22
---

## Statement

**PROVED** The finite estimate in §5 has the following form. Fix $m\ge1$, $r_k=2^{-k}$, and a finite set of unit vectors in $\mathbb R^d$. At $x$ let $n_1,\ldots,n_m$ follow Lipschitz probability rows $\pi_k(x;n_{k-1},n_k)$ with a fixed starting state. Write $w_{\bf n}$ for the product of the rows. For real functions $u_t(x)$ continuous in $t>0$, uniformly bounded, uniformly Lipschitz in $x$ and supported in one compact set for $0<t\le2$, define
$$
 F_{ij}=\max_{r_j\le t\le 2r_i}u_t,\quad
 \Phi_{\bf n}=\sum_{[i,j]}n_i(F_{ij}-u_{r_i}),\qquad
 v_l=\sup_{0<t,t'\le4r_l}|u_t-u_{t'}|.
$$
Sum over maximal constant runs in the history. Put $T_k=r_k E_x\sum_b|\nabla_x\pi_k(x;n_{k-1},b)|$, with $E_x$ expectation over histories at the given point. Then
$$
 \left|\sum_{\bf n}\int_{\mathbb R^d} w_{\bf n}\operatorname{div}\Phi_{\bf n}\,dx\right|
 \le\sum_{k\le l}\int_{\mathbb R^d} T_k v_l/r_k\,dx .
$$

## Why it works

**CHECKED** Integrate by parts and differentiate one probability factor at a time. Summing the suffix probabilities gives one. At fixed prefix the differentiated row sums to zero, so subtract the entire potential of the prefix terminated at $k-1$ before taking absolute values. A switch at $k$ leaves all preceding runs unchanged. A continuation changes only the last maximum, by at most $v_k$, since its old interval contains $r_{k-1}=2r_k$ and the new radii are smaller. Each fresh run costs at most $v_l$ at its distinct starting index. This proves the bound even for zero transition entries.

If $T_k\le C$ and $\int v_l\le r_l p_l$ with $\sum_l p_l<\infty$, the cost is at most $2C\sum_l p_l$ since $\sum_{k\le l}r_l/r_k<2$. The disk proof also needs weighted packing for the part of $v_l$ that lacks this simple estimate.

## Limits

**ARGUED** A common baseline within a row is essential. Bounding each differentiated path by its whole history can include an old maximum at every subsequent step. I did not check all spatial packing estimates for the auxiliary label law.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth testing for a scale-dependent random partition of a boundary slice. Differentiate the partition along a link rotation, close the old history and measure the remaining log-likelihood oscillation. A rare row with tiny likelihood can make the oscillation unbounded. Test the weighted integral before summing over links. No cutoff-uniform bound is established.
- **ARGUED** Endpoint Sobolev bounds for centered ball averages in higher dimensions (2026-12-22), open. The prefix argument survives unchanged. Test first whether the directional estimates of the disk proof can deliver the required oscillation and packing bounds.
