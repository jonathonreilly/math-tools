---
name: Truncation and slope test for affine identities
does: Certify an identity on unbounded ordered integer profiles by a finite table and slope tests.
use_when: Case distinctions depend on bounded shifts of partial sums and active expressions are affine.
kind: computation-to-proof
field: Dynamical algebraic combinatorics
status: proved
checked: Codex checked the asymmetric cap conditions and the exact residual formula by hand.
source: https://hexagonmath.org/2612.05768v1 §2 family collapse, §4 truncation soundness and §5 orbit average
found: 2026-12-22
---

## Statement

PROVED for five gaps. CHECKED dimension-free form. Let $g_i\in\mathbb N$ including zero, $x_j=\sum_{i\le j}g_i$, $x_0=0$. Take a finite sum of affine functions in $x$ switched by Boolean combinations of $x_i+k\le x_j+l$, integer offsets with $k-l\le C$ and $l-k\le C-1$ for a positive integer cap $C$. At each attainable truncated tuple $b_i=\min(g_i,C)$ sum the active affine forms to get $L_b=c+\sum_j d_j x_j$. If $L_b(x(b))=0$ and $\sum_{j\ge i}d_j=0$ whenever $b_i=C$, the sum vanishes on the whole domain. One may test a superset of attainable tuples.

## Why it works

Each comparison tests a consecutive gap sum against an upper threshold at most $C-1$ or a lower threshold at most $C$. Capping preserves truth. The exact correction is
$$L_b(x(g))-L_b(x(b))=\sum_{i:b_i=C}(g_i-C)\sum_{j\ge i}d_j.$$
In the paper a distinguished cell fixes a translated antichain's possible shift separately for addition and removal. This collapses a long sum to two guarded evaluations. The four-row identities then use caps 6 and 7. Addition at an ideal equals removal after rowmotion, so their differences average to zero over a cycle.

## Limits

Allowing the guard $g_1\le C$ breaks invariance. Checking just the values misses $g_1-C$ on the region $g_1\ge C$. A global constraint such as total size at least $m>C$ may be false after truncating a valid point. Include these boundary tuples. I did not replay the author's Lean tables.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth testing on **geometric bookkeeping**. Express an alternating sum of bounded-range translated packet counts on the two tori in ordered seam gaps. Check that every saturated slope cancels, including wraparound cases. Stop when connected weights depend on a gap beyond the cap. This can remove local bulk terms but gives no decay for winding terms.
- ARGUED — suited to the general trapezoid rowmotion homomesy problem. Try five rows by seeking affine toggle certificates before enumerating caps.
