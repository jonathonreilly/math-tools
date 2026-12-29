---
name: Parity balance by replacing a permanent with a determinant
does: Bound the signed imbalance between two families of permutation decompositions with identical cell counts.
use_when: Matching two expansions gives factorial cell weights and leaves one global sign.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex. Expanded the Gaussian monomials and derived a finite bound that also explains the small-order exception.
source: https://hexagonmath.org/2612.09668v1 §5, overlap profiles and signs, proof of balance.
found: 2026-12-28
---

## Statement

PROVED for the paper's profiles. CHECKED finite version. Take two ordered lists of $n\ge1$ permutations of $k\ge1$ symbols whose sums of permutation matrices agree at $m$. Give each such ordered pair weight $\prod m_{ij}!$ and sign the product of all $2n$ signs. With $S,I$ the signed and unsigned totals over all such pairs and all profiles $m$,
\[
0<S/I\le \frac{(n+k)^{k^2} k^{nk}}{(k!)^{2n}}.
\]
This is exponentially small for fixed $k\ge3$. In particular each parity has weight fraction $(1\pm S/I)/2$.

## Why it works

CHECKED. For independent standard complex Gaussian entries of $Z$ with unit second moment, $S=\mathbb E|\det Z|^{2n}$, $I=\mathbb E|\operatorname{per}Z|^{2n}$. Angular integration enforces equal cell counts, radial integration supplies factorials. Hadamard and independent row norms bound $S$ by $[((n+k-1)!)/(k-1)!]^k$. If $\nu(m)$ counts one list, weighted Cauchy gives $(k!)^{2n}\le I\sum_m1/\prod m_{ij}!\le I(k^n/n!)^k$ by dropping column constraints. Pairing factors $i,k+1-i$ shows $(k!)^2>k^k$ for $k>2$.

## Limits

CHECKED. At $k=2$ counts fix the number of swaps, hence $S=I$. This argument does not give the conditional probability of a long cycle at a given profile. I did not verify the paper's uniform overlap estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested only as a diagnostic for a replica sign sum. Check the four-leg Haar integral first. Intertwiner weights must match cell factorials or have a controlled replacement. Even perfect parity balance gives no bound on a positive neutral trace.
- Alon–Tarsi conjecture (2026-12-28) — ARGUED. The unrestricted moment cannot certify a specified Latin-square coefficient. Test whether restricting to all-ones counts preserves strict positivity.
