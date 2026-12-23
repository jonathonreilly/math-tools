---
name: Alternating Orlicz summands
does: Splits the power modular into two separable summands each excluding a copy of the original space.
use_when: A property of a direct sum is being inferred from its component embeddings.
kind: counterexample
field: Banach space geometry
status: proved
checked: Growth control, diagonal bounds and alternating limits by Codex (hand check)
source: https://hexagonmath.org/2612.05814v1 §9, Theorem 1.8 and Lemma 9.1, pp. 60–65
found: 2026-12-22
---

## Statement

PROVED. Let $1<p<\infty$, $p\ne2$, $0<d<\min(p-1,|p-2|)$. Take positive integers $n_k$ with $s_k=n_k\log(2)/p$, $s_1\ge1/d$ and $s_{k+1}-2s_k\ge(2k+1)\max(s_k,1/d)$. Define $b=0$ on $(-\infty,0]$, $b=(-1)^k k$ on $[s_k,2s_k]$, interpolating linearly in the gaps. For $\sigma=\pm1$ use
$$M_\sigma(t)=p\int_0^t v^{p-1}(1+e^{-\sigma b(\log v)})^{-1}dv.$$
On $[0,1]$ the two Orlicz spaces with Luxemburg norm are separable. Their maximum-norm sum contains $L^p$ diagonally with lower bound $2^{-1/p}$ and upper bound one, yet neither admits a linear isomorphic embedding of $L^p$.

## Why it works

CHECKED. The weights sum to one and their logarithmic derivatives have modulus at most $d$. Thus $tM''/M'$ lies between $p-1-d$ and $p-1+d$ almost everywhere. Sum the modulars at the larger norm to get the lower bound. At $t_k=e^{s_k}$, $M_\sigma(t_kz)/t_k^p$ alternates between subsequential limits zero and $z^p$ by dominated convergence.

PROVED exclusion. Randomize indicators at several dyadic levels with coefficients equal to square roots of convex weights. Khintchine and Paley–Zygmund force the modular of every normalized convex combination of squared images, after taking its square root, between fixed positive constants. For $p>2$ use weak compactness and Mazur in the modular $M(\sqrt{\cdot})$, then superadditivity and the low plateaus. For $p<2$ use common convex tails to preserve additivity on dyadic children. Subadditivity for both signs and Fatou first bound the limiting sum of $p/2$ powers and then force it below itself by a positive constant.

## Limits

The exclusion is stronger than failure of the identity map. I checked the construction and limit mechanism, not every embedding estimate. The diagonal copy is not asserted complemented.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The example cautions against inferring a property of a full hierarchy from separate subspaces, but gives no spectral estimate.
