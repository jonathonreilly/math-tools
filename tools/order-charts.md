---
name: Reversible transport of finite ordered charts
does: Implement many partial order isomorphisms in one stationary chain with arbitrarily small mismatch.
use_when: A walk must keep a whole tuple of ranks aligned and still have independent instructions.
kind: construction
field: Ramsey theory and probability
status: proved
checked: CHECKED here by dual separation and transpose couplings for inverse letters
source: [Family 327, §3, finite order averaging and reversible chart transport](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nontrivial-Markov-Type-Forces-Superreflexivity-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $\Lambda$ be finite totally ordered and let a finite nonempty alphabet have a fixed-point-free involution $s\mapsto s^{-1}$. For increasing bijections $T_s:D_s\to R_s$ between subsets with $T_{s^{-1}}=T_s^{-1}$, and any $\epsilon>0$, there exist $B$ and a finite stationary reversible marked chain on strictly increasing maps $C:\Lambda\to\{1,\dots,B\}$. Its letters are independent uniform. At each stationary step with letter $s$, with probability at least $1-\epsilon$,
$C'(a)=C(T_s a)$ simultaneously for all $a\in D_s$. The same bound holds conditional on the letter.

## Why it works

CHECKED. For every ordered pair of distinct increasing subtuples of the same length put the difference of the two image point masses in its own $\ell^1$ block. If the convex hull of these chart vectors stays at distance $\epsilon$ from zero in sum norm, a separating functional gives one bounded test per pair. Bin their values to width below $\epsilon$ divided by the number of pairs. CITED finite Ramsey at each arity gives a common homogeneous image of size $|\Lambda|$, contradicting separation. No comparisons means any chart works. A convex combination thus supplies a chart law $\nu$ with all equal-length image laws close in total variation.

Maximally couple the two subtuple laws and sample the remaining coordinates conditionally, obtaining a coupling $\lambda_s$ of $\nu$ with itself. Use its transpose for the inverse. Choose a fresh uniform letter, then sample $C'$ from $\lambda_s(C,\cdot)/\nu(C)$ on positive masses. The stationary marked edge mass $\lambda_s(C,C')/|\mathcal S|$ is reversible.

## Limits

The bound is stationary, with at most $n\epsilon$ failure over $n$ steps by a union bound. It is not uniform given the chart. Exact matching of a right shift on two points would equate the laws of strictly ordered bounded ranks. Ramsey size can be immense.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. Ordered time samples alone cannot preserve the periodic gauge geometry or supply quantitative control of the required chart size.
