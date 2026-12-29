---
name: Positive stopping on randomly shifted angular trees
does: Preserve positivity while damping interactions and sum their separated squared errors without paying for the tree depth.
use_when: Ordered packets admit local energy envelopes, and the Fourier overlap cost grows linearly with ancestor size.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex on the telescoping coefficients, boundary probability and cumulative-mass summation.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/intersections.pdf §§3–4, pp. 5–8, equations (12)–(17)
found: 2026-12-28
---

## Statement

PROVED as steps of the shell argument. Take finitely many integer indices in a range of length $<P$, a power of two. Shift all nested dyadic grids of sizes $1,\dots,P$ by the same uniform integer modulo $P$, adjoining a common parent if needed. At each point take complex $u_k$, nonnegative $D_k$, $D_I=\sum_{k\in I}D_k$, $t>0$, and a smooth nonincreasing $F$ equal to one through 1 and zero from 2 on. For least common ancestors $I(k,l)$,
\[
 Y=\sum_k|u_k|^2+\sum_{k\ne l}\mathbb E F(D_{I(k,l)}/t)u_k\bar u_l\ge0 .
\]
The following sufficient estimate isolates the summation in §4. Suppose these are functions on $\mathbb R^2$, $|u_k|^2\le C D_k$, $\int\sum D_k\le C$. For dyadic $b,d\ge1$, take a group of terms $B_{kl}u_k\bar u_l$ with distinct ordered pairs $k\ne l$, Fourier supports of overlap at most $Cb^2d$, and
\[
 |B_{kl}|\le C_N b^{-N}d^{-1}(1+D_{[k,l]}/t)^{-N},\quad N>2
\]
where $[k,l]$ includes both endpoints in either order. Then the sum of the groups has squared $L^2$ norm $O(t)$ uniformly in the number of levels.

## Why it works

CHECKED with $h_I=F(D_I/t)$ and zero above the root, sum $(h_I-h_{\mathrm{parent}})|\sum_{k\in I}u_k|^2$ plus diagonal corrections $(1-h_{\{k\}})|u_k|^2$. All coefficients are nonnegative and telescope to the desired ones before averaging. If $m\le|k-l|<2m$, the event that the ancestor has size $s=dm$ requires a boundary at scale $s/2$, of probability at most $4/d$. Average **before** squaring. The source obtains the $b^{-N}$ decay by anisotropic smooth frequency decomposition.
 
Plancherel and overlap now cost $O(b^{2-2N}/d)$ times the integral of $\sum_{k\ne l}D_kD_l(1+D_{[k,l]}/t)^{-2N}$. For fixed $k$ in each direction the $D_l$ are increments of the cumulative mass. Compare with $\int_0^\infty(1+v/t)^{-2N}dv\le t$. Sum the resulting norms over dyadic $b,d$.

## Limits

Positivity alone gives no overlap control. In the paper the estimate is for separated differences with $b\le m/8$. Higher frequency pieces have a separate vanishing $L^1$ error under invisibility. I did not recheck all multiplier and sibling estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED possible diagnostic for a decomposition by ordered spin labels. First test the overlap assumption on a fixed output representation. Every equal-spin tensor square contains the singlet, so the diagonal part must stay separate. Even separated input spins with fixed difference can feed one output for arbitrarily many inputs. Raw Clebsch–Gordan support fails this test.
- Planar thick-set observation (2026-12-28) — PROVED with a separate concentration condition on unit cells in Theorem 1. A diffuse collection of scales can escape it.
