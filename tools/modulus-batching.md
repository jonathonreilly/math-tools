---
name: Batching residue deletions by harmonic weight
does: Uses a graph with small projections to make a set omit one class for every large modulus at small total cost.
use_when: A union bound counts the same deletions many times.
kind: counting
field: Sieve theory
status: proved
checked: CHECKED a finite version with explicit harmonic cost by hand.
source: https://hexagonmath.org/2612.05746v1 §5, cleanup lemma
found: 2026-12-22
---

## Statement

PROVED mechanism, CHECKED finite version. Let $1\le Q\le N$ be integers, $A\subset[0,Q)\cap\mathbb Z$ nonempty, $f:A\to[0,Q)\cap\mathbb Z$ and
$| (f+j\,{\rm id})(A)|\le\epsilon |A|$ for integers $0\le j\le\lfloor 2N/(Q+1)\rfloor$. Put $H_N=\sum_{i=1}^N1/i$. For any $\delta>0$ and any subset of $\{1,\ldots,N\}$ one can delete at most the fraction
$$8 H_N\epsilon\log(1+H_N/\delta)+2\delta$$
to miss a residue class modulo every integer greater than $Q$.

## Why it works

CHECKED. Work first on $[1,2N]$. For untreated $Q<p\le N$ let $Z=\sum 1/p$ and $z_w=\sum_{p-w\in A}1/p$ over these moduli. Each $p$ contributes $|A|$ times for $1\le w\le N$, so some $wz_w\ge |A|Z/H_N$. Treat this batch with classes $f(p-w)$ modulo $p$. Hits are $jw+f(x)+jx$ for $x=p-w$. There are at most $4N/w$ choices of $j$, hence at most $4NH_N\epsilon z_w/Z$ hits. For $Z\ge\delta$, $z_w/Z\le2\log((\delta+Z)/(\delta+Z-z_w))$. Telescope until $Z<\delta$, then take zero classes for the remainder. Translate all classes by a common uniform negative shift from $0$ to $-(N-1)$. Each original point is hit with probability at most the union size divided by $N$. Larger moduli already miss a class.

## Limits

ARGUED. The stated fraction can exceed one. Uniformity in the slopes and a common translation matter. This step alone gives no sharp tuple asymptotic.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No admissible translation of a common residue design is apparent.
- Admissible tuple diameter (2026-12-22). PROVED in §5. Taking a subset preserves all earlier omitted classes.
