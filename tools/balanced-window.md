---
name: Exact balance in a sliding window
does: Bounds the probability that every consecutive window of a prescribed even length has nonzero sum.
use_when: An exact zero is needed and sign control is available only on disjoint blocks.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex via disjoint blocks, including ties. Lean checked the deterministic crossing in LocalChecks.crossing.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000029-pke-from-noisy-3xor/tex/parities.tex#L87-L92 (Balanced intervals, in the section on parity samples).
found: 2026-12-22
---

## Statement

**PROVED** in note 29 for independent fair signs in any fixed order, $N=2^u$ and $J\mid N$ a power of two at most $N/2$. Some consecutive interval of length $b=N/J$ has sum zero except on an event of probability at most $2^{1-J}$.

**CHECKED** sharpening. Let $2\le b\le N$ be any even length and $J=\lfloor N/b\rfloor$. For independent fair signs the failure probability is at most
\[
 2^{1-J}\left(1-2^{-b}\binom{b}{b/2}\right)^J.
\]
For dependent signs let $B_1,\ldots,B_J$ be the sums of the first $J$ disjoint blocks. For $\sigma=\pm1$, suppose
$\Pr(\sigma B_j>0\mid \sigma B_i>0,\ i<j)\le p_{\sigma,j}$
whenever the conditioning event has positive probability. The bound becomes $\sum_{\sigma=\pm1}\prod_j p_{\sigma,j}$.

## Why it works

**CHECKED.** Moving the window one position subtracts one sign and adds one. Every sum is even and each change has magnitude at most two. A positive sum followed, even much later, by a negative sum forces a zero in between. Thus failure requires either all $J$ block sums strictly positive or all strictly negative. Multiply the conditional probabilities along each event. For fair independent signs a block ties in exactly $\binom b{b/2}$ of $2^b$ assignments, and negation pairs the rest. This proves the sharpening and hence the source bound. Disjoint blocks alone would give only the probability of missing all ties.

## Limits

**CHECKED.** For odd $b$ a tie is impossible. If all signs copy a single fair sign, every marginal is fair and failure is certain. An order chosen after seeing the signs need not preserve the block law. The proof gives existence somewhere, with no prescribed centre or independent choice of its location.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed as a standalone test.** Try sliding a cut until signed local contributions balance. The Wilson action contributions are real and an exact crossing need not occur. Even for a sign proxy, a common global sign defeats the probability bound. Balancing a proxy gives no estimate of either torus mass.
- **Discrepancy theory (2026-12-22) · ARGUED, untested.** A useful one-coordinate baseline for simultaneous interval balancing. Opposite orthants no longer force a path through the origin, so this does not supply a vector discrepancy theorem.
