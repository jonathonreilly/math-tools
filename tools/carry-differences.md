---
name: Carry compensation for Gaussian differences
does: Propagate half-order divisibility through products and quadratic exponential twists.
use_when: An alternating Gaussian binomial sum has root-of-unity factors with multiplicity.
kind: algebraic
field: Enumerative combinatorics
status: proved
checked: Codex verified the carry inequality and the induction at a multiple of the period.
source: https://hexagonmath.org/2612.07574v1 §2, closure and base lemmas, §3 local proposition
found: 2026-12-28
---

## Statement

PROVED — In a commutative unital ring fix $Q,\pi$ and integer $e\ge1$. Assume $\pi\mid Q^e-1$ and $\pi\mid {n\brack i}_Q$ whenever $0\le i\le n$ and $i\bmod e>n\bmod e$. Here the brackets are Gaussian binomials evaluated as polynomials. For a sequence let $E$ be forward shift and $\Delta_k f=(\prod_{r=0}^{k-1}(E-Q^r)f)(0)$. Call $f$ level $s\in\mathbb N_0$ if
$$\pi^{\lceil(\lfloor k/e\rfloor+s)/2\rceil}\mid\Delta_k f\quad(k\ge0).$$
Levels add under multiplication and persist under shift. Both $x^j$ with $x\equiv Q^i\bmod\pi$ for $i\ge0$, and $z^{\binom j2}$ with $z\equiv1\bmod\pi$, have level zero.

## Why it works

CHECKED — Expand $\Delta_k(fg)=\sum_i{k\brack i}_Q\Delta_i f\,\Delta_{k-i}(E^ig)$. Shift stability follows from $\Delta_k E=\Delta_{k+1}+Q^k\Delta_k$. The two floors add to $\lfloor k/e\rfloor$ or one less. In the latter case the residue carry pays exactly the missing factor. For exponentials the difference factors as $\prod_{r<k}(x-Q^r)$. Consequently $g(j)=z^j-1$ has level one, including $\Delta_0g=0$. For $h(j)=z^{\binom j2}$ use $\Delta_{k+1}h=\Delta_k(gh)+(1-Q^k)\Delta_kh$. Induct to exponent $\lceil(\lfloor k/e\rfloor+1)/2\rceil$ using the product rule through order $k$. At multiples of $e$ the second term gets the extra factor, and at zero it vanishes.

## Limits

For $Q=q^M$ in $\mathbb Z[q]$, $\pi=\Phi_D(q)$, take $e=D/\gcd(D,M)$. Counting the simple cyclotomic factors in the factorial ratio gives precisely the carry. For unit $Q$, expand $\Delta_n$ with coefficients $(-1)^{n-j}Q^{\binom{n-j}2}{n\brack j}_Q$ to match a desired sum. The closure lemma alone does not cover arbitrary quadratic phases. I did not replay the formal proof.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. Cyclotomic divisibility of a formal expansion gives no archimedean smallness for real Wilson weights.
