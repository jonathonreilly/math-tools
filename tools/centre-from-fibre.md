---
name: Recovering a centre from one scalar fibre
does: A free module over one central parameter and a scalar-centred specialization determine the entire centre.
use_when: Filling a puncture kills a central boundary variable and the quotient algebra is understood.
kind: rigidity
field: Skein algebras
status: proved
checked: Codex proved the free-module criterion and checked a failure when central torsion is present
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/frohman-gelca-torus.html §8, Theorem EW 3.32 using EW 3.31
found: 2026-12-28
---

## Statement

CHECKED (general criterion extracted from the paper). Let $R$ be a commutative ring and $B$ a unital $R$-algebra free over a central polynomial ring $R[z]$ on a basis containing $1$. If for some $a\in R$ the centre of $B/(z-a)B$ consists of scalar multiples of $1$, then $Z(B)=R[z]$.

## Why it works

CHECKED. Expand a central element as a finite polynomial in $z-a$ with coefficients in the $R$-span of the basis. Its constant vector is scalar by specialization and basis independence. Subtract it. Divide by $z-a$, which is injective by freeness, so every commutator of the quotient vanishes. Repeat to exhaust the degree.

PROVED. For the once-punctured torus over a domain with $A$ a unit of infinite multiplicative order, $z$ is the peripheral class. Filling sends it to the trivial-loop scalar. Independent peripheral powers times slope monomials supply the free basis. The closed torus has scalar centre by the slope commutator formula.

## Limits

A surjection onto one scalar-centred algebra is insufficient. For example take $B=k[z]\times k$ with polynomial action $f\mapsto(f(z),f(1))$. The fibre at zero is $k$, but the central idempotent $(0,1)$ is missed. I did not check the topological basis proof.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. A fixed boundary holonomy in a Wilson integral need not be central in a local operator algebra. Verify centrality and absence of parameter torsion before trying this descent.
