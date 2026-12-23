---
name: Heavy labels before Hall matching
does: Converts a tail bound on conflict counts into a simultaneous coprime assignment.
use_when: Each class has a few labels capable of blocking almost every site.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex, both passes and strict Hall threshold by hand
source: https://arxiv.org/pdf/2612.33488v1#page=4 (§2, Theorem 5 and Corollary 6)
found: 2026-12-22
---

## Statement

PROVED. In a finite graph of maximum degree $D\ge1$ partition moving vertices into independent classes $C$ of sizes $h_C$, with disjoint pools $L_C$ of $h_C$ distinct positive integers. Fixed vertices have distinct outside labels with no prime factor above $Q\ge3$. All pool assignments are safe at primes $\le Q$ (no adjacent multiples). Designate at most $e_C$ exceptional sites in $C$. Write $r_{CB}$ for the largest number of nonexceptional neighbors in $C$ of a vertex of $B$, $a_B(p)$ for the number of multiples of $p$ in $L_B$. Let $U_C$ bound the number of pool labels forbidden by large primes of any possible set of up to $D$ neighbors. Take any upper weights
$$W_C(v)\ge e_C+\sum_{B\ne C}r_{CB}\sum_{p\mid v,\ p>Q}a_B(p).$$
There is an assignment coprime on every edge if integers $0\le b_C<h_C$ satisfy
$$b_C+e_C+\sum_{B\ne C}r_{CB}b_B\le h_C,\qquad
\#\{v\in L_C:W_C(v)>h_C-b_C-s\}<b_C+s$$
for each integer $1\le s\le\min(U_C,h_C-b_C)$ in each class.

## Why it works

CHECKED. Place the $b_C$ heaviest labels first, on regular sites avoiding selected neighbors in previously processed classes. The first bound pays for all exclusions. Then match each residual pool against all assigned neighbors, including preplacements in later classes. A Hall obstruction of size $s$ misses more than $h_C-b_C-s$ sites, hence some site forbids all $s$ labels and $s\le U_C$. Every obstructing label exceeds the weight threshold. So do the removed labels by ranking. This contradicts the second bound.

## Limits

Do not recompute the ranking on reduced pools. I did not replay the finite grid checks in §§9–11.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A matching can place exceptional sites but does not bound their Gibbs mass.
- Prime labeling of trees (2026-12-22) — untested. Try splitting by parity, then test the first inequality on a high-degree hub before estimating tails.
