---
name: Divisibility chains indexed by exponent gaps
does: Turn multiplicatively dependent bases and a divisibility antichain into a digit budget and an equality obstruction.
use_when: Each atom is a sum of powers and shifting every exponent up multiplies the atom by an integer.
kind: counting
field: Additive number theory
status: proved
checked: CHECKED by Codex (deriving the general digit bound and resolving the saturated base-three case below). The authors’ Lean project was not replayed.
source: https://hexagonmath.org/2612.07490v1 A common obstruction, theorem and proof
found: 2026-12-27
---

## Statement

PROVED. For integers $q\ge4,L\ge1$, the number $q^L-1$ cannot be a sum of terms $q^a+(q^2)^b$, $a,b\in\mathbb Z_{\ge0}$, with no term dividing a different occurrence. This includes $(4,16)$ and $(5,25)$, the latter with even targets.

CHECKED extension by hand. Let $q\ge2$ and $0<N<q^L$. Allow any specified collection of pairs $(a,c)$ of nonnegative exponents for terms $q^a+q^c$. Let $D$ be the set of absolute gaps from allowed pairs with both entries below $L$. A necessary condition under the same divisibility rule is
$$
s_q(N)\le 2|D|\le 2L
$$
where $s_q$ sums the base-$q$ digits. In equality at the first bound the digit vector must be exactly the degree sequence of one edge per allowed gap on vertices $0,\ldots,L-1$, loops counting twice.

In particular for $(q,q^2)=(3,9)$ even the equality case $N=3^L-1$ is **impossible for every $L\ge2$**. The case $L=1$ is represented by $1+1$.

## Why it works

PROVED mechanism. Positivity puts all exponents below $L$. For fixed $d=|a-c|$ every term is $q^{\min(a,c)}(1+q^d)$, a single divisibility chain. There are at most $|D|$ terms. Before carries each term supplies two units. A carry destroys $q-1$ units, while $q^L-1$ needs $(q-1)L$.

CHECKED. In base three every gap $0,\ldots,L-1$ is available using $c=0$. Saturation forces one term of each gap and no carry. Since $c=2b$ is even, each odd gap contributes one unit to the odd places and each even gap contributes zero. This supplies $\lfloor L/2\rfloor$ units in total, while the target needs $2\lfloor L/2\rfloor$. The strict deficit starts at $L=2$.

## Limits

CHECKED. Terms with distinct gaps can still divide each other. The degree condition is only necessary. Allowing repeated equal terms, cancellation by negative terms or unrelated bases can destroy the chain count. The extra base-three claim is a hand derivation here, outside the paper's stated theorem.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no use seen. Neither the positivity of characters pointwise nor a prohibition on comparable contributions is available in a general Wilson expansion.
- Primitive additive bases (2026-12-27). ARGUED, untested. Before searching for dense representations, quotient atoms by common shifts and test residue-class deficits at saturation. The test loses force as soon as multiple carries are affordable.
