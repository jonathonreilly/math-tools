---
name: Recognizing a braid representation from a Krammer vector
does: Certify an entire generic two-index braid action by testing two adjacent relations on one vector.
use_when: The dimension is known and the distant generators fix a localized state.
kind: rigidity
field: Braid representations
status: proved
checked: CHECKED by Codex. Reconstructed the three-strand intertwiner, checked the parameter map and tested degeneration.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/homological-quantum-braid-reps.html — §§4–6, HD 1.31, 1.34–1.37, 1.66 and Theorem A
found: 2026-12-28
---

## Statement

CITED in §4 (HD 1.37), applied in the PROVED comparison in §6. Let $n\ge2$, $F$ a field containing $\mathbb Z[Q^{\pm1},T^{\pm1}]$ injectively and $a,b$ the respective images. Let $S_0,\ldots,S_{n-2}$ be invertible on an $F$-space of dimension $\binom n2$, with the type A braid relations (commutation at distance at least two and $STS=TST$ for neighbors). Suppose $0\ne y$ satisfies
$$S_0y=-ba^2y,\qquad S_i y=y\quad(i\ge2).$$
For $n\ge3$ put $u=S_1y,\ v=S_0u$ and require
$$S_0 v=a u+(a^2-a)y+(1-a)v,\qquad
S_1 u=a y+(1-a)u-(a^2-a)b v.$$
Then the action is the Lawrence–Krammer action in this convention. An explicit basis is
$$v_{jk}=(S_{j-1}\cdots S_0)(S_{k-1}\cdots S_1)y,\quad 0\le j<k<n,$$
with empty products omitted. This also identifies two actions satisfying the test by matching their bases.

## Why it works

Moving the right endpoint and then the left generates the standard pair basis. The local relations are the missing reverse moves. CITED. HD 1.37 supplies recognition, using generic irreducibility to exclude collapse. CHECKED. In the standard representation the $-ba^2$ eigenspace for $S_0$ is the first pair line, since modulo that line the remaining blocks have eigenvalues $1,-a$. Thus recognition does give the displayed basis for the chosen $y$. On three strands the remaining move is $S_1v=S_0S_1S_0y=-ba^2v$. In §6, $a=s^{-2}, b=-q^2$ sends distinct Laurent exponents to distinct exponents, so algebraically independent $q,s$ suffice.

## Limits

I did not reconstruct generic irreducibility, the homological rank or the quantum vector. At $a=1,b=-1$ all $S_i=I$ pass, even when $n=3$, and the three proposed vectors coincide. The field comparison gives no integral lattice isomorphism.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. Wilson transfer operators have no supplied braid relations or generic two-parameter orbit of this dimension.
