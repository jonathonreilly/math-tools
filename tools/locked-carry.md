---
name: Locked carries in reciprocal divisor layers
does: Replaces infinitely many exponents in a divisor-sum problem by at most three finite subset tests.
use_when: Complementary divisor symmetry reverses layers and the maximum digit sum is strictly below two base units minus one.
kind: counting
field: Additive number theory
status: proved
checked: Codex checked the carry induction and the converse for both parities. The eight exhaustive searches were not rerun.
source: https://hexagonmath.org/pdf/2612.00217v1 §2 Theorem 2, pp. 1–3
found: 2026-12-22
---

## Statement

PROVED. Let $m$ be a positive integer, $p$ a prime not dividing $m$, $\sigma(m)=\sum_{d\mid m}d\le2p-2$, $k\ge1$. Write $D$ for the positive divisors of $m$, $C(A)=\{m/d:d\in A\}$ and $s(A)=\sum_{d\in A}d$. A subset of divisors of $n=mp^k$, stable under $d\mapsto n/d$ and summing to $2n$, exists exactly when some $A\subseteq D$ has $s(A)=p$, $s(C(A))=2m-1$ and the applicable test below also holds.

* $k=1$ has no further test.
* Even $k$ needs $B=C(B)\subseteq D$ of sum $p-1$.
* Odd $k\ge3$ needs $B\subseteq D$ with $s(B)=s(C(B))=p-1$.

Requiring the representation to contain $n$ amounts to also requiring $1\in A$.

## Why it works

CHECKED. Use sets $A_j$ of selected divisors after dividing each layer by $p^j$. Then $A_{k-j}=C(A_j)$, $u_j=s(A_j)$ and $u_j+c_j=pc_{j+1}$ with $c_0=0$, $u_k+c_k=2m$. Integrality follows from the sum. Since $u_j+c_j\le2p-1$ inductively, every carry is zero or one. Zero first carry empties both outer layers and makes the top equation impossible. Once one, each further carry is positive and hence one. Conversely put $A,C(A)$ outside and fill interior pairs by $B,C(B)$, using the symmetric $B$ throughout for even $k$. The sum telescopes.

## Limits

At $\sigma(m)=2p-1$ a carry of two is no longer excluded by this estimate. Coprimality is needed for unique layers. Definitions that separately require a representation by proper divisors need that condition checked as well.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Representation multiplicities have no corresponding digit bound.
- Strong pseudoperfection (2026-12-22) — PROVED finite reduction used to separate ordinary and endpoint-forced representations uniformly in the exponent.
