---
name: Expected dimension from ranks of scalar bilinear forms
does: Bounds the dimension of a bilinear zero set and detects when the full-rank part is dense.
use_when: The equations are bilinear after regrouping and linear combinations of them have tractable ranks.
kind: algebraic
field: Algebraic geometry
status: proved
checked: CHECKED by Codex by dimension counts on both projections, including the strict variant.
source: https://doi.org/10.5281/zenodo.25652332 §3.2, Theorems 3.5–3.9 and projection lemma, pp. 10–13
found: 2026-12-26
---

## Statement

**PROVED in the example. CHECKED general form.** Over an algebraically closed field take finite-dimensional spaces $X,Y,Z$ of dimensions $n,m,p$ with $1\le p\le\min(n,m)$, and bilinear $B:X\times Y\to Z$. Put
$$R_k=\{\lambda\in Z^*:\operatorname{rank}(\lambda B)\le k\}.$$
If $\dim R_k\le k$ for every $k$ including zero, then $\dim B^{-1}(0)=n+m-p$. If all inequalities for positive ranks attained by nonzero forms are strict, the reduced zero set is irreducible.

## Why it works

**CHECKED.** Adjoin the projective annihilator
$$I=\{(x,[\lambda]):\lambda B(x,-)=0\}.$$
At exact rank $k$ the dimension is at most $(\dim R_k-1)+(n-k)\le n-1$. The zero-rank hypothesis excludes a nonzero silent multiplier, since $R_0$ is linear. On the stratum where $B(x,-)$ has corank $c>0$, the incidence fibre has dimension $c-1$, while the solution fibre has dimension $m-p+c$. Thus this part costs at most $\dim I+1+m-p$. On the full-rank open set there is a vector bundle of rank $m-p$. **CITED.** Krull's height theorem bounds every component below by $n+m-p$. Strictness therefore leaves only the closure of the bundle.

**PROVED.** For $E=\mathbb C^8$, take $X=Y=(\Lambda^2E)^3$ and $B=\sum U_i\wedge V_i$ in $\Lambda^4E$. A single-pair rank $k$ becomes $3k$. The paper bounds the dimension of that rank locus by $3k$ using a Cartan slice and the nullcone. At $k=14$ a tangent estimate cuts the crude 43 to 42. Thus $168-70=98$. Removing one basis vector forgets 42 variables subject to 35 homogeneous linear equations in them, with nonempty fibres of dimension at least seven. This gives the seven-dimensional case $126-35=91$ by height.

## Limits

**ARGUED.** The rank inequalities are sufficient. A failed bound may be waste in the incidence estimate. I did not verify the 94 orbit representatives or the exceptional tangent calculation. The seven-dimensional argument can bypass those inputs using the trivector estimate in this batch.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No immediate use. A dimension drop among spin-network contractions says nothing by itself about the size of the Wilson integral near the exceptional locus.
