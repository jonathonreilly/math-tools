---
name: Force integer variables and their dimension cost with commuting Lie triples
does: Converts nonzero integer solutions of polynomial equations to an exact additive set of matrix sizes.
use_when: Integer unknowns must be represented by ordinary matrix equations without specifying matrix size.
kind: algebraic
field: Representation theory and tensor complexity
status: proved
checked: CHECKED by Codex — raising identity, endpoint and dimension filtration by hand
source: https://hexagonmath.org/2612.09706v1 §11, dimension accounting and the additive set of sizes
found: 2026-12-28
---

## Statement

PROVED. Over any characteristic-zero domain take an integer polynomial $f$ in $h\ge1$ variables. For each variable impose on square matrices of common size
$$[H,E]=2E,\quad[H,F]=-2F,\quad[E,F]=H,\qquad
Z^2=(H+I)^2+4FE,$$
with $Z$ commuting with its triple. Require all different quadruples to commute pairwise across quadruples and $f(Z_1,\ldots,Z_h)=0$. The possible positive sizes are exactly the nonempty finite sums, allowing repetition, of $\prod |z_i|$ over roots $z\in(\mathbb Z\setminus\{0\})^h$ of $f$. In particular an empty root set gives no sizes.

## Why it works

CHECKED. Extend scalars to an algebraic closure of the fraction field. Choose a joint eigenspace of the $Z_i$, then a common highest weight vector for the $H_i$ by maximizing under steps of $+2$ in one coordinate. For one triple, $E F^j v=j(\lambda-j+1)F^{j-1}v$. The first killed power $k$ forces $\lambda=k-1$ and hence $Z$ eigenvalue $\pm k$. The rectangular array of lowered vectors is independent by distinct weights and nonzero by raising back. It spans an invariant subspace. Induct on the quotient, retaining each polynomial relation.

Conversely use $v_0,\ldots,v_{k-1}$ with $Hv_j=(k-1-2j)v_j$, $Fv_j=v_{j+1}$ and $Ev_j=j(k-j)v_{j-1}$, interpreting missing vectors as zero. Then $(k-2j)^2+4j(k-j)=k^2$. Choose either sign for $Z$, tensor independent triples and take direct sums.

## Limits

No characteristic-$p$ conclusion. Without cross commutation the dimensions need not multiply. The separate passage to general tensor catalysts in the paper assumes a Bézout domain.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No gap application. This controls which finite representation sizes occur without controlling transfer energies.
- Hilbert's tenth problem over the rationals (2026-12-28). ARGUED, limited analogy only. Unknown matrix size is essential, so this does not encode integers by a fixed list of rational scalar equations.
