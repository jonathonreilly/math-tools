---
name: Prefix omissions on smooth divisor tiles
does: Finite forbidden patterns give a global density bound that includes every boundary tile.
use_when: Forbidden subsets are preserved under multiplication by an integer.
kind: counting
field: Extremal number theory
status: proved
checked: Codex verified eight mask inclusions in Lean 4.36.0 and checked their interpretation and density implication by hand
source: https://hexagonmath.org/2612.05798v1 §2, equations (1)–(7), pp. 2–3
found: 2026-12-22
---

## Statement

PROVED. Take distinct primes $p_i$, positive integer widths $e_i$ and $C=\{\prod p_i^{v_i}:0\le v_i<e_i\}$. Suppose a hereditary family of admissible subsets excludes all dilates of its forbidden patterns. If admissible subsets of each prefix $C\cap[1,t_j]$ must omit at least $j$ elements for increasing thresholds $t_1,\dots,t_s$, any admissible subset of $[1,N]$ has size at most
$$N\left(1-\delta\sum_{j=1}^s1/t_j+o(1)\right),\qquad
\delta=\prod_i\frac{1-p_i^{-1}}{1-p_i^{-e_i}}.$$
For distinct denominators with no one reciprocal equal to a sum of other reciprocals, use primes $2,3,5$, widths $4,2,2$ and thresholds $6,12,15,20,30,40,60,120$.

## Why it works

CHECKED. Divide valuations with remainder by $e_i$. Bases with valuations divisible by $e_i$ have density $\delta$ by geometric series (tails are bounded by divisibility probabilities). Their tiles partition the integers. Every base $a$ costs one omission for each $at_j\le N$, so sum the base counts. Here $\delta=1/3$, reciprocal sum $9/20$, giving $17/20$.

CHECKED separately in Lean 4.36.0, theorem prefixMasks, only propext reported. In the survey workspace see work/Prefix.lean and work/prefix.log. Bit $i$ represents subset $i$ of the 15 terms other than 1. The mask for element $j$ alternates blocks of $2^j$ zeros and ones by geometric division. The recursive tables count enough present elements and find a selected weight $120/m$ attainable by summing strictly smaller selected weights. The kernel checks inclusion of the first mask in the second at all eight prefixes.

## Limits

The bit interpretation, harmless deletion of denominator 1 and asymptotic step are hand arguments here. The authors' Lean project was not replayed. Cross-tile identities can only strengthen the bound. The larger-box result in §2 is computational only.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The torus partition function does not factor over disjoint divisor tiles.
- Erdős #301 (2026-12-22) — PROVED upper bound as above. To approach density one half, compare weighted omission increments rather than the largest complete tile's independence number.
