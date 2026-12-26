---
name: Averaging the last argument of a Hochschild cocycle
does: Construct a bounded primitive without requiring an averaging operator to commute with the coboundary.
use_when: A twisted right random walk has only multiplier-valued harmonic maps.
kind: algebraic
field: Bounded Hochschild cohomology
status: proved
checked: Codex checked the endpoint selection and the coboundary sign by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vanishing-of-higher-bounded-Hochschild-cohomology-September-23-2026/paper.pdf §§3–5, Liouville theorem and separable primitive
found: 2026-12-22
---

## Statement

PROVED. Let $M$ be of type $\mathrm{II}_1$ with separable predual and faithful normal tracial state. For a bounded separately ultraweakly continuous $k$-linear $f:M^k\to M$, $k\ge2$, with $df=0$, there is a bounded $(k-1)$-linear $g$ with $dg=f$ and $\|g\|\le\|f\|$. The convention for $d$ on degree $k$ is left multiplication on the first argument, then adjacent products with signs $(-1)^j$ for $1\le j\le k$, then right multiplication with sign $(-1)^{k+1}$.

## Why it works

Use the [rare-level walk](rare-level-walk.md). Its harmonic identity $T(x)=\mathbb E[T(xU)U^*]$ forces $T(x)=T(1)x$ for bounded linear maps continuous in $L^2$ on norm balls. Indeed $D(W_n)=T(W_n)W_n^*$ is an $L^2$-bounded Hilbert martingale on successive products. If two different endpoints $a,b$ are in the support of its limit, the disjoint first and reversed last half of a long product put $D(W_n),D(W_n^{-1})$ near $a,b$ with positive probability by symmetry and the martingale Cauchy bound. For each fixed number of independent products that bound also makes $D$ of a distinct-index word close to $D$ of its first block. Intersect with the free moment tests after fixing the endpoint tolerance, then diagonalize in a tracial ultrapower. [First-letter rigidity](first-letter-rigidity.md) forces equality. Determinism and density give the multiplier.

Apply Cesàro averaging to $P f(\mathbf a,x)=\mathbb E f(\mathbf a,xU)U^*$ and take a pointwise ultraweak cluster point $F$. Countable summable weights allow passage of $P$ to the limit. The last-slot $L^2$ continuity modulus of the normal slice on balls passes through the averages and lower semicontinuity. Thus $F(\mathbf a,x)=h(\mathbf a)x$. CHECKED. Average $(df)(a_1,\ldots,a_k,v)v^*$ under the same Cesàro law of products. The last term is $(-1)^{k+1}f$. The others become $dh$. Hence $g=(-1)^k h$.

## Limits

The argument gives a bounded primitive. It does not assert normality of this cluster point. The separate reductions for arbitrary algebras were not rechecked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no immediate use. A Poisson equation for transfer dynamics would require summable departures from equilibrium. A Liouville theorem supplies no such rate.
