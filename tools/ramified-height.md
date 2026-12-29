---
name: A late ramified prime bounds the layer of every small point
does: Makes bounded-height enumeration effective in an infinite algebraic tower by certifying a new prime at each step.
use_when: A common inertia element moves each new element and acts trivially on many residue fields.
kind: logic
field: Arithmetic geometry and computability
status: proved
checked: CHECKED by Codex — local inequality and normalized place weights by hand
source: https://hexagonmath.org/2612.09708v1 §9 Height bounds from a late ramified prime
found: 2026-12-28
---

## Statement

PROVED. Let $F_0=B$ be a number field and $F_s/F_{s-1}$ have fixed prime degree $r$, with $F_s/B$ abelian. At each $s\ge1$ suppose a rational prime $p>2^s$ unramified in $F_{s-1}$ has a place $v_0$ of $B$ above it with total ramification in the new layer at a place over $v_0$. Every $\alpha\in F_s\setminus F_{s-1}$ has absolute multiplicative Weil height satisfying
$$2^{s/(r[B:\mathbb Q])}<p^{1/(r[B:\mathbb Q])}\le2H(\alpha)^2.$$
For a computable tower with effective finite-layer presentations and embeddings this gives membership and finite bounded-height lists in the union.

## Why it works

CHECKED. Inertia lies in the last relative group and exhausts it. Abelianness makes the same group work over all places above $v_0$. Its nonidentity element $\sigma$ moves $\alpha$ by prime degree. The local difference is at most $p^{-1/r}$ for integral $\alpha$ with $|p|_v=p^{-1}$. For a nonintegral element invert first, introducing the two local height factors. Their global product is $H(\alpha)^2$. At infinity pay two in total. Places over $v_0$ carry weight $[B_{v_0}:\mathbb Q_p]/[B:\mathbb Q]$ independently of tower height. Apply the product formula to $\alpha-\sigma\alpha$.

## Limits

For height at most $A\ge1$ stop at a layer $s_0$ with $2^{s_0}>(2A^2)^{r[B:\mathbb Q]}$. Ramification at just one place with vanishing weight would give no such bound. The existence of the needed ramified primes for every construction in the paper was not checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. There is no arithmetic height or inertia action on the Wilson sequence.
