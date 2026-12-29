---
name: Exact vanishing of a second valuation by a dimension cutoff
does: Polynomial growth through a cost gap forces bounded inputs to have exactly zero value in a second filtration.
use_when: A limit only gives small values and later arguments need literal equality despite a nondiscrete value group.
kind: rigidity
field: Valuation theory
status: proved
checked: CHECKED by Codex by a separate finite-dimensional proof avoiding ultraproducts
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-klt-complements-for-Fano-contractions-September-25-2026/build/sections/cheap-collapse.tex#L260-L386 (§ on exact vanishing)
found: 2026-12-26
---

## Statement

**PROVED.** For each $i$, let $V_{m,i}$ be nested linear subspaces of a field over $k_i$, indexed by nonnegative integers, containing $1$ in degree zero, with $V_mV_n\subset V_{m+n}$. Real valuations $v_i,w_i$ are trivial on $k_i$. There are $r$ probes $y_j$ of uniformly bounded degrees and bounded $v_i$-values, of $w_i$-value zero. Both valuations are Gaussian on the probes, meaning every nonzero polynomial over $k_i$ takes the minimum of its monomial values. For fixed $C>0$ and $M_i,S_i,R_i\to\infty$, in each degree $m\le M_i$ suppose $b=m+v_i\ge0$, no finite cost belongs to $(Cm,S_i]$, and
$$
 \dim V_{m,i}/\{F:b(F)>S_i\}\le C(1+m)^r,\qquad b(F)>S_i\implies w_i(F)>R_i.
$$
Zero has infinite value. Any nonzero sequence $F_i$ of bounded degree and bounded $v_i$-value has $w_i(F_i)=0$ eventually.

## Why it works

**PROVED.** The paper quotients a bounded-degree ultraproduct by elements of diverging valuation and obtains algebraicity over the probes.

**CHECKED, finite alternative.** Bound the degrees by $d\ge1$ and choose a single $N$ with $(N+1)^{r+1}> C(1+m)^r$, $m=d(r+1)N$. On the tail all products $F^a y^\alpha$ with exponents through $N$ lie in that degree. There is a nontrivial combination $P(F,y)$ of cost $>S_i$, possibly the zero element. Divide the polynomial by the lowest occurring power $F^b$, $b\le N$. The quotient evaluated at the inputs is still in $V_m$, and its cost exceeds $Cm$ eventually because it lost at most $N|v_i(F)|$. The gap pushes it back above $S_i$. Its $w_i$-value must therefore be positive. But every nonzero coefficient polynomial in $y$ has value zero. For $w_i(F)>0$ the constant term is uniquely least, and for $w_i(F)<0$ the top term is uniquely least, giving value at most zero either way. This also covers $r=0$.

## Limits

Dividing may take a relation below the high cutoff. The empty interval is what repairs this. Gaussianity for $w_i$ must apply to coefficients varying with $i$. The finite argument does not need Gaussianity for $v_i$. The paper's construction of the gap was not verified.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. Spectral filtration by transfer energies lacks the valuation law. Squaring a centered real observable can restore a vacuum component.
