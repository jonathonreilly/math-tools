---
name: Matching jets in two short lists of functions
does: Exclude frequent near-coincidences in value with a large derivative discrepancy under separate index-time bounds.
use_when: Two adaptive approximations agree at sampled times and a union bound over all pairs is too expensive.
kind: rigidity
field: Kakeya theory and incidence geometry
status: proved
checked: Codex checked the jet scales, Jacobian, volume exponent and sharp list-size example.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/paper.pdf) §3, two-color matching [TeX lines 268–778](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/build/sections/03-comparison.tex#L268-L778)
found: 2026-12-22
---

## Statement

PROVED. Fix integers $J>D\ge1$ and $d_0<1$. There cannot be a sequence $N\to\infty,\ K=N^{o(1)}\ge1$ with two lists of at most $N^{d_0+o(1)}$ real $C^{J+1}$ functions on a unit interval, derivatives through order $J+1$ bounded by $K$, and a probability on $(i_1,i_2,t)$ satisfying both conditions below.

1. Each marginal on $(i_c,t)$ is dominated by $K\pi_c(i_c)\,dt$ for some probability vector $\pi_c$.
2. Almost surely the two chosen values differ by at most $K/N$, but at least one derivative of order $1,\ldots,D$ differs by at least $1/K$.

The paper also gets a sufficiently small fixed power tolerance by diagonal contradiction.

## Why it works

PROVED. Select common gap exponents $\beta_j$ for the derivatives, capping very small gaps above exponent one. For accuracy $N^{-a}$ take time depth $r(a)=\max_{1\le j\le J}(a-\beta_j)/j$ and nested jet depths $l_j(a)=\max_{x\le a,\ x\ge0}(x-jr(x))$. Taylor transport works since $l_j-l_{j+i}\le ir$ and $r(x)\ge x/D$. Record time, both central jet bins and past states at a fixed finite grid. One arm and the finest time determine the other up to subpower choices, giving final log count at most $d_0+r(1)+o(1)$ in base $N$.

On a trimmed piece with active order $m$, $r'=1/m$, $l_j=a-jr$ through $m$. Reuse a fine bin for the two order-$m$ derivatives. Its conditional entropy is $O(b\log N+1)$ for grid step $b$. The chain rule makes its likelihood growth $\le N^{b^{5/4}}$ except for few steps and samples. Refresh the event at a finer state, choose an arm whose normalized control differs from the preceding one, then draw a new time given that arm index and coarse time bin. Discard low-mass index bins. Bound each surviving kernel given the whole past and never divide by future success.

CHECKED. With $m+1$ legs and final time $s$, control jumps $\Delta U_p$ at internal times $s_p$ contribute $\Delta U_p(s-s_p)^{m-j}/(m-j)!$ to jet $j<m$. The absolute determinant is
$$
 \frac{\prod_p|\Delta U_p|\prod_{p<q}|s_p-s_q|}{\prod_{j=0}^{m-1}j!}.
$$
It follows by extracting jumps and using Vandermonde. A child costs time width $N^{-b/m}$ times jet widths $N^{-(1-j/m)b}$. Thus descendant growth must pay at least $b(1/m+(m+1)/2)-(m+1)b^{5/4}$ up to vanishing errors on good steps. Integrating the weaker $1+1/m$ rate forces $1+r(1)$, impossible.

## Limits

Grid and trimming choices precede the large-$N$ limit. The statement gives no explicit tolerance. I did not verify every selection and Taylor error in that limit. CHECKED sharpness at list exponent one. Take $i,j\in\{0,\ldots,N-1\}$, $f_i(t)=i/N+t,\ g_j(t)=j/N$. Sample $t$ uniform on $[0,1/2]$, $i$ uniform in the first half for even $N$, and $j=i+\lfloor Nt\rfloor$. Both marginals are dominated by four times uniform index times Lebesgue. The value error is $\le1/N$ and the slope gap is one.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. A finite effective-action ansatz could be compared along an interpolation parameter. Kill it if the fitting label encodes the sampled coupling too precisely, violating the index-time bound. The lemma gives no pressure control at a prescribed coupling.
- Oscillatory integral problems with tangencies — ARGUED, untested. Try it before counting exceptional pairs of phase branches.
