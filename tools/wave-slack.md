---
name: Swap slack with compulsory pile transitions
does: Turns the excess over an inversion bound into a monotone pruning test for partial reversals.
use_when: A move transports labels across one cut while also breaking or restoring local equalities.
kind: construction
field: Combinatorics
status: proved
checked: CHECKED by Codex by hand for the lower bound and by a separate Lean 4 implementation for the 24-, 26- and 40-pile paths.
source: https://doi.org/10.5281/zenodo.25657773 §§2–5 and associated witness archive | https://doi.org/10.5281/zenodo.25652349 restricted first version, metadata only
found: 2026-12-26
---

## Statement

**PROVED in the revision.** Start with two copies of each label in its own pile, in order $n,\ldots,1$ with $n\ge2$. End in increasing order. Exchange distinct labels between adjacent piles. Write $\Psi$ for half the sum of $\operatorname{sgn}(u-v)$ over cards in strictly ordered piles, $u$ on the left. Let $e_m$ count piles changing equality status in move $m$ and $h_i$ count such changes at pile $i$. Every solution of length $a$ satisfies
$$
3a-n(2n-1)=\sum_m(3+\Delta_m\Psi-e_m/2)+\tfrac12\sum_i(h_i-2).
$$
All terms are nonnegative. **CHECKED.** In a prefix use only the moves so far and replace $h_i-2$ by $\max(0,h_i-2)$. Exceeding the left side rules out every completion in at most $a$ moves.

## Why it works

**CHECKED.** Exchange $x$ on the left with $y$ on the right, leaving companions $z,w$. With $s=\operatorname{sgn}$ the change is
$$s(y-x)+[s(z-x)-s(z-y)+s(y-w)-s(x-w)]/2.$$
Each companion contributes at least $-1$, improved to $-1/2$ when tied with either swapped label. Every pile must mix and then close, including the odd central pile crossed by a travelling card. Telescope from $n(n-1)$ to its negative. At zero slack the mover on the left must be the maximum and its partner the minimum. Sweep consecutive edges forward or backward to encode long paths compactly.

## Limits

**CHECKED.** The archived paths take 376 and 442 swaps respectively, matching the bound. The independent checker rejects invalid and equal exchanges. **CHECKED.** I separately converted all 139 printed waves for 40 piles into a Lean list. The kernel verified the 1054 legal moves and final state, so the total slack is two. **CITED.** The source places the two losses at steps 532 and 587. I did not test their positions. **ARGUED.** Restricting to selected sweeps or using neural ranking can lose solutions. Failure of such a search proves nothing.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use apparent. Wilson weights do not impose compulsory paired transitions on every history.
- Winkler’s sorting pairs conjecture (2026-12-26) · ARGUED. Open in the revision. Test the forced first and last sweeps at 42 piles with zero slack before attempting a general construction.
