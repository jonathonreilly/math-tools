---
name: Polynomial moment cost of deleting vertices
does: Converts a stretched-exponential finite-cluster tail into polynomial sensitivity to a deleted set, including marked bonds.
use_when: Comparing a punctured model to the full model costs an exponential in the number of holes.
kind: bound
field: Independent percolation
status: proved
checked: CHECKED the tail split and the Poisson insertion formula.
source: https://hexagonmath.org/pdf/2612.06885v1 Yan Ru Pei, equation (4) and Lemma 2, pp. 3–4.
found: 2026-12-24
---

## Statement

**PROVED.** On an infinite connected locally finite graph with a transitive symmetry preserving a symmetric nonnegative kernel $`J`$ with zero diagonal, connected positive support, unbounded range and finite row sum $`M`$, use independent Poisson bond counts with means $`\beta J(x,y)`$ on unordered pairs. Assume $`0<\beta<\infty`$ and the full finite-cluster tail $`\Pr(n\le|C|<\infty)\le B e^{-c\sqrt n}`$. Delete finite $`F`$, take the cluster $`D`$ of any remaining vertex. For integers $`p\ge0,\ 0\le j\le2`$, let $`N`$ count ordered distinct bond copies in $`D`$ with graph lengths respectively in $`I_1,\dots,I_j`$, with the empty list counted once. Then $`\mathbb E[|D|^pN\,;\,D\text{ finite}]\le C(1+|F|)^k\prod_i\sum_{y:d(o,y)\in I_i}J(o,y)`$, uniformly in the sets and vertex.

## Why it works

**PROVED.** Suppressing every bond incident to $`F`$ costs at most $`e^{\beta M|F|}`$ in a probability comparison. Cap at one up to $`n=(2\beta M|F|/c)^2`$. Beyond it the full cost fits inside half the tail exponent. For marks, remove one copy using $`\mathbb E[Z f(Z-1)]=\lambda\mathbb E f(Z)`$ for Poisson $`Z`$. Explore the first cluster, then apply the induction outside that enlarged deleted set.

## Limits

**ARGUED.** Independence of exterior bonds after exploration is essential to the marked argument. The constants and degree depend on the model, moment and number of marks. A divergent $`\beta M/c`$ can exhaust the gain.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Apply only if an actual positive comparison process controls bad cells. A residual exterior interaction after conditioning prevents the insertion proof. Open.
