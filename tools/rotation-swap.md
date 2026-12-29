---
name: Local divisibility test for rotated parity words
does: Excludes cycles by removing a common prefix and suffix from the difference of two affine numerators.
use_when: Periodic itineraries have two rotations differing by a short balanced edit.
kind: algebraic
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex by hand for composition, positivity, the adjacent case and the balanced-word reduction. No source code replay.
source: https://doi.org/10.5281/zenodo.25644876 §§3 and 5 pp. 2–3
found: 2026-12-28
---

## Statement

**PROVED.** In a positive integer cycle of $S(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs, let $p$ be the length and $o$ the odd count. For a binary word $v$ put $r=|v|$, $s=|v|_1$ and $C(v)=\sum_{k=0}^{s-1}2^{i_k}3^{s-1-k}$ with zero-based one positions $i_k$. If two rotations have form $a0v1b,a1v0b$, then
$$0<2^p-3^o\ \mid\ 4C(v)+2^{r+1}-3^s.$$
The right side is positive. An adjacent exchange forces the period-two orbit. This includes every primitive cyclically balanced parity word (counts in equal length cyclic factors differ by at most one).

## Why it works

**CHECKED.** $2^{|w|}S_w(x)=3^{|w|_1}x+C(w)$ on the realizing inputs. A positive cycle must be mixed. Every rotation numerator is a multiple of the same denominator, coprime to six. The middle numerators are $6C(v)+2^{r+1}$ and $3^s+2C(v)$, with difference scaled by $2^{|a|}3^{|b|_1}$. Also $C(v)\ge3^s-2^s$ by $i_k\ge k$. For $v$ empty the difference is one. Modulo eight, $2^p=3^o+1$ requires $p<3$.

For balance, prefix counts $n_j$ have discrepancies $pn_j-oj$ of range less than $p$ by averaging all shifts. Their maximum $t$ gives $n_j=\lfloor(oj+t)/p\rfloor$. Primitivity forces $\gcd(o,p)=1$ since an increasing affine map with a periodic point fixes it. Rotations realize all intercepts modulo $p$, and intercepts zero and one change just one internal prefix count.

## Limits

**CHECKED.** No forced exchange for arbitrary words. Requiring divisibility only gives a necessary condition.

## Tried on

- Collatz conjecture (2026-12-28). **ARGUED, open.** For many edit pairs take the gcd of the reduced differences. A word without any such pair defeats this screen.
- Yang–Mills (2026-12-28). **ARGUED.** No common integer denominator for rotated Wilson weights is apparent.
