---
name: Two-sided packing of arithmetic itineraries
does: Turns matching past and future words into a spacing bound and a growth envelope into factor complexity.
use_when: An integer orbit has distinct states in a short band but many repeated symbolic windows.
kind: counting
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex by hand for the two moduli, refinement and asymptotic threshold. The reported census was not used.
source: https://doi.org/10.5281/zenodo.25644876 §§1–4 pp. 1–2
found: 2026-12-28
---

## Statement

**PROVED.** Let $2x_{i+1}=x_i$ on even positive integers and $2x_{i+1}=3x_i+1$ on odd ones. Label distinct orbit values in $[B,C]$ by a chosen preceding parity word with $b$ ones and a following word of length $c$ starting at the value. Include the words and lengths in each label. The number of distinct values per label is at most $1+\lfloor(C-B)/(3^b2^c)\rfloor$. In a finite refinement tree replace each capacity from the leaves up by the smaller of itself and the sum of its children's capacities, provided the children partition their parent.

If the first $N\ge2$ states are distinct and $(x_0+1)3^{N-1}<2^{L+N-1}$, $L\ge1$, the infinite itinerary contains at least $N$ different length-$L$ factors. On an injective orbit $\liminf p(L)/L\ge\log 2/\log(3/2)$ for factor count $p$.

## Why it works

**CHECKED.** Subtract the affine recurrences for two realizations. Across a past of length $a$, $2^a$ times the final difference equals $3^b$ times the initial difference. A common future similarly forces $2^c$ into the present difference. Coprimality multiplies the spacings even with overlapping windows. For the second test $x_i+1\le(3/2)^i(x_0+1)$ keeps all states below $2^L$. Apply just the future spacing and let $N/L$ approach the threshold from below.

## Limits

**CHECKED.** A different starting seed for each $L$ need not satisfy the asymptotic argument. No bound on the number of occupied labels is supplied.

## Tried on

- Collatz conjecture (2026-12-28). **PROVED** for excluding irrational mechanical tails since such words have at most $L+1$ factors from the phase cutpoints, and repetition contradicts irrational density. **ARGUED, open** for irregular tails.
- Yang–Mills (2026-12-28). **ARGUED.** No divisibility spacing for continuous holonomies is evident.
