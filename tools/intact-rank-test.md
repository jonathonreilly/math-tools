---
name: One intact progression testing four rank groups
does: Find a single progression meeting four dense sets while avoiding both holes and all ordered triples.
use_when: A near parity split of an order must be tested using long steps only, with sparse deletions allowed.
kind: rigidity
field: Additive combinatorics
status: proved
checked: CHECKED by Codex on the denominator weights, spoiled-class count and long-step threshold.
source: https://github.com/mocca95/erdos-195-inversions/blob/584be975b3fdb1c481a0505e3e99013f882a44ba/output/pdf/cuts.pdf §§3–4, Lemmas 3–4, pp. 2–4
found: 2026-12-28
---

## Statement

PROVED. Write $B_R=[-R,R]\cap\mathbb Z$. Take a sufficiently large absolute integer $B$, a power of two $H\ge2$, and $N/H\ge e^{B^4}$. Order a subset $S$ of $B_{4N}$ with at most $N/(HB^{32})$ holes and at most $N^2/(H^2B^{64})$ ordered nonconstant three-term progressions with absolute step at least $N/(2B^2)$, allowing either sign. In a class modulo a power of two $p\le H$, put $M=N/p$, $Q=\lfloor M/B^2\rfloor$. For any four subsets of this class in $S\cap B_N$ each of size at least $M/10000$, there is an odd $q\in[Q,2Q)$ and one class modulo $pq$ meeting them all, entirely in $S$ inside $B_{4N}$ and free of ordered triples there.

## Why it works

In coordinates $x=g+pn$ use moduli with no prime factor below $Y=B^2$. For each dense set $D$ the sum of squared deviations of residue counts from $|D|/q$ over these $q$ and residues is $O((Q+M/Y)|D|)$. CHECKED a reduced Fourier fraction of denominator $d$ gets weight at most $3/d$ from multiples. For $V\le d<2V$ the spacing $1/(4V^2)$ and the integral of the derivative of the squared Fourier sum bound the point sum by $(4V^2+8\pi M)|D|$. Sum dyadically.
 
Misses therefore spoil $O(Q^2/B^2)$ pairs against $\gtrsim Q^2/B^{2/3}$ candidates by elementary inclusion-exclusion over small primes. Each hole costs at most $Q$ pairs. Each long triple of step $e$ costs at most $8M/Q$ because the integer $|e|/(pq)$ determines $q$, then the triple determines the residue. The budgets leave a pair. Every triple there is tested since $pQ\ge N/(2B^2)$.

## Limits

The constants are asymptotic and very large. Meeting four groups separately on four lines would not certify their relative order. I did not verify every constant in the later prefix iteration.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Arithmetic order on a punctured interval and sparse long progressions have no evident pressure analogue.
- Erdős 195 (2026-12-28) — PROVED use the first and last rank groups of both children. The intact triple-free order forces parity comparisons. A long triple alone need not extend to an ordered four.
