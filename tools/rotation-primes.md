---
name: Forcing prime divisors by rotation on invariant tensors
does: Choose a prime-power tensor length to contradict a proposed period via a trace congruence.
use_when: Rotation has a known trace at lengths one beyond multiples of a candidate period.
kind: algebraic
field: Hopf indicators
status: proved
checked: CHECKED by Codex. Proved the congruence using the cyclotomic polynomial and verified the regular group example.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/hopf-frobenius-schur.html — §6, Theorem D (HF 3.8), converse direction, with §5 for finiteness
found: 2026-12-28
---

## Statement

PROVED in outline with CITED tensor identities. Let $p$ be prime, $n>0$, $p\mid d$ for a positive integer $d$. Suppose that for each $q=p^a>1$ congruent to $1$ modulo $n$ there is a complex vector space of dimension $d^{q-1}$ with an operator $R$ satisfying $R^q=I$ and $\operatorname{tr}R=1$. Then $p\mid n$. It suffices that the dimension be divisible by $p$ and the integral trace be prime to $p$.

For finite-dimensional semisimple complex Hopf $H$, $d=\dim H$, take $n$ any positive index with $\mathrm{id}^{*n}=\eta\varepsilon$. The paper uses the invariant part of the $q$-fold tensor power of the regular comodule with cyclic rotation. Its trace is $\operatorname{tr}(S\circ\mathrm{id}^{*(q-1)})$, hence $1$ since $S\eta\varepsilon=\eta\varepsilon$ projects onto the unit line.

## Why it works

CHECKED. If $p\nmid n$, the finite unit group modulo $n$ supplies $q$ (take $p$ for $n=1$). Write the trace as $f(\zeta_q)$ by counting eigenvalues with multiplicity at each power of a primitive root. If this trace is an integer $t$, then $\Phi_q$ divides $f-t$ in $\mathbb Z[X]$. Evaluation at one gives $\dim V-t\equiv0\bmod p$, since $\Phi_{p^a}(1)=p$. For $H=\mathbb C[G]$, invariant tuples multiply to $1$ and a fixed tuple is constant with $g^q=1$. As $g^n=1$ and $(q,n)=1$, only the identity works.

## Limits

The general invariant dimension, rotation stability and trace identity are CITED. I did not rebuild them. Composite lengths with two different prime divisors lose the congruence because $\Phi_q(1)=1$. A real estimate near an integer is insufficient.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. Wilson weights make the relevant traces continuous in the coupling. A permutation of replicas alone gives no integer trace for the weighted operator.
- Kashina exponent conjecture (2026-12-28) · ARGUED. This forces prime support. The single congruence loses higher valuations, so does not prove divisibility by the dimension.
