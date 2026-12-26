---
name: Cubic strip tilt and disjoint path witnesses
does: Converts rarity of negative crossing excess to rarity with positive slack and then counts repeated bad visits by disjoint occurrence.
use_when: Path endpoints are adaptive and crossing costs have a quadratic likelihood under scaling.
kind: comparison
field: First-passage percolation
status: proved
checked: CHECKED here by the Gamma Laplace transform and the itinerary and composition counts.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/main.pdf — Part I, §4 on characteristic lengths and §6 on disjoint witnesses
found: 2026-12-22
---

## Statement

**PROVED** (two reusable implications). Put iid Gamma weights of shape $\kappa>0$, rate $\lambda>0$ on the undirected square lattice. Write $r(x,y)=y-bx$, $|b|\le1$, and fix $m>0$, $a\in\mathbb R$, $K>0$. In $-n\le x\le2n,\ |r|\le8s$ let $E$ mean some internal crossing from $x=0$ to $n$ costs less than $mn+Ks$, and $F$ that one costs less than $mn+a r(\Delta P)-s$. For integers $s\ge1,n=s^3$ and fixed $\eta m>K+16|a|+1$ with $\eta s/n\le1/2$,
$$P(E)\le e^{144\kappa\eta^2}P(F)^{1/2}.$$

Separately, suppose a bad simple path with $N$ full chunks and a remainder yields a coarse itinerary starting at a fixed index, each of $N$ transitions with at most 49 choices. At least $t=\lfloor N/16\rfloor$ disjoint edge witnesses certify decreasing finite-coordinate events determined by itinerary positions, each of probability $\le p$. Repetitions of the same event are allowed. Then the probability of any such path is at most $196^N p^t$, summable if $196p^{1/16}<1$.

## Why it works

**CHECKED.** Scale all internal weights by $\alpha=1-\eta s/n$. The $16s$ bound on transverse displacement gives $E\Rightarrow F$ in the new sample. The single-edge likelihood $\alpha^{-\kappa}\exp[-\lambda(\alpha^{-1}-1)t]$ has second moment $(1-(1-\alpha)^2)^{-\kappa}$. With at most $144ns$ edges the log second moment is $\le288\kappa\eta^2 s^3/n$. Apply Cauchy–Schwarz. The cubic scale balances the likelihood even though the path is selected.

Allocate witnesses to positions in $\binom{N+t}{t}\le4^N$ ways. **CITED** the BK disjoint-occurrence inequality for product measures, applied in the paper through monotone finite approximations, costs $p^t$ per list, without counting individual paths. Shared boxes are allowed, shared witness edges are not.

## Limits

The implications still require rarity of $F$ and construction of the disjoint certificates. In the paper shorter-scale grids repair arbitrary endpoints before extracting those witnesses. I did not independently check all repairs. The separate strict convexity proof for exponential weights uses stationary paths and a cocycle, not this implication alone.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** For a region with $V$ weights and needed relative change $\delta$, test $V\delta^2$ before any path counting. Exact likelihood control would require a uniform susceptibility bound under tilt. Wilson plaquettes are dependent and the required monotone disjoint witnesses are missing.
