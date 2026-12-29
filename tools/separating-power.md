---
name: Separating conjugates without changing a power class
does: Finds an integral representative whose weighted product recovers the whole cyclotomic coefficient field from any branch.
use_when: Adjoining a radical may lose its root-of-unity label, but the input can change by a power.
kind: algebraic
field: Algebraic number theory
status: proved
checked: CHECKED by Codex — checked the root multiset argument, degree count and exceptional case of order two.
source: https://hexagonmath.org/2612.09634v1 §5, admissibility lemma, and §6, generation theorem
found: 2026-12-28
---

## Statement

PROVED. Let $K$ be a number field, $q\ge2$ a prime power, $c$ a primitive integral element of $K/\mathbb Q$ (choose 0 over $\mathbb Q$), $f\in K[X]$ nonzero at all primitive $q$th roots. Choose a positive integer $N$ clearing denominators of $N^q f$. For primitive $\eta$ write
$$ W(f,\eta)=\prod_{1\le a<q,\ (a,q)=1} f(\eta^{a^{-1}\bmod q})^a.$$
For $n=[K:\mathbb Q]\varphi(q)$ and $d=q^2\varphi(q)/2$, some integer $0\le m\le dn(n-1)$ gives $g=N^q f(X)(X+c+m)^q$ with $\mathbb Q(W(g,\eta)^2)=K(\eta)$ simultaneously for all $\eta$. Every $W(g,\eta)$ is nonzero, integral, has no purely imaginary conjugate and agrees with $W(f,\eta)$ modulo $q$th powers in $K(\eta)$.

## Why it works

For each embedding $j$ of $K$ and each primitive $\eta$, evaluate $W(jg,\eta)$ as a polynomial in $m$. Its distinct roots have mean $-j(c)$ minus the mean of all primitive roots. The root with multiplicity $q$ then determines $\eta$. CHECKED. Distinct labels thus give distinct squares of degree $2d$. At most $2d\binom n2$ shifts collide. At a collision-free shift the squared element generates the entire degree-$n$ rational algebra $K[X]/\Phi_q$ by interpolation. Evaluating on one factor gives the claim, and every radical $t^q=W(g,\eta)$ recovers the square as $t^{2q}$.

## Limits

Zero would repeat above a fixed embedding when $q>2$. When $q=2$ a zero would force $c$ rational and $m=1$, outside the singleton search for $K=\mathbb Q$. Nonzero imaginary values collide after squaring with their conjugates. The argument presumes an initial representative. I did not certify the global character realization or analytic reconstruction.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen for Wilson integrals.
- Hilbert's twelfth problem (2026-12-28) — PROVED as the source's branch-independence step in one formulation. Other formulations of explicit class field theory remain outside this check.
