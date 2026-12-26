---
name: Finite memory for conditional averaging on a cube
does: Turn a deterministic cycle of random switches with blocked sites into a scalar energy recursion.
use_when: A full cycle of the reference projections erases centered data and each error spreads along untouched directions.
kind: decay-and-gaps
field: Probability and shuffling
status: proved
checked: Rebuilt the propagated edge norm, the disjoint half conditioning and the tail constant (Codex, by hand)
source: OpenAI 238 [§§3–4, one-cycle energy lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Optimal-order-mixing-of-the-Thorp-shuffle-September-26-2026/paper.pdf) and OpenAI 238 [§3, finite memory and arbitrary blockers](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-information-under-deterministic-coordinate-sweeps-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. On the $n=2^d$ binary cube, $d\ge1$, use each coordinate in fixed cyclic order. Independently at every edge of each active matching, swap the endpoints with probability $1/2$. Mark arbitrary initial blockers and follow their paths. On the $m\ge\alpha n$ free sites, $0<\alpha\le1$, start a deterministic real, zero-sum vector $f_0$, zero elsewhere. Average on free pairs, move a lone free entry to the unique free output, and keep blocked entries zero. This includes the conditional law of an unmarked label minus uniform free mass. Indeed the paths fix exactly the visited coins.

Write $i_s$ for the step from $s$ to $s+1$, $a_s=E\|f_s\|_2^2$ in counting measure and $b_s=E\sum_x f_s(x)^2 1_{\{x+e_{i_s}\ {\rm blocked\ at}\ s\}}$. Then

$$
 a_t=\sum_{j=1}^d2^{-j}b_{t-j}\quad(t\ge d),\qquad
 a_t\le\left[(1-\alpha/4)^{t-2d}
      +4\alpha^{-1}e^{-\alpha^2n/4}\right]a_0\quad(t\ge0).
$$

The second manuscript allows specified blockers. The first principally uses a random list.

## Why it works

CHECKED. Subtract the deterministic coordinate average. On a lone free edge the error is a fresh signed half-entry times an endpoint difference. Unrolling $d$ steps erases the initial term. Conditional centering kills cross times and independent signs kill cross edges. The two endpoints spread on disjoint sets of size $2^{j-1}$, giving $2(1/2)^2/2^{j-1}=2^{-j}$.

At step $s\ge d$ condition just after the preceding use of its coordinate. During that use the two half counts are rebalanced by at most $n/2$ fair independent decisions. The probability of a deficit $\alpha n/4$ on either side is at most $2e^{-\alpha^2n/4}$ by the two tails of one count. The intervening arrays are independent across halves and each site in the opposite half is marginally uniform there. Thus the squared flow in one half sees the earlier blocker fraction of the other. Use pathwise $a_0$ as the energy cap on bad histories. This gives $b_s\le(1-\alpha/2)a_s+2e^{-\alpha^2n/4}a_0$. Subtract half the memory identity at the preceding time to get $a_{s+1}\le(a_s+b_s)/2$, which even permits starting the decay at $d$.

## Limits

ARGUED. The bound averages over blocker histories. One prescribed path can force transport. Without independence across halves or exact annihilation, additional covariance and surviving initial terms must be estimated. The additive floor alone gives no decay to zero at fixed $n$.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open only as an auxiliary calculation. Try the identity for centered boundary predictions after gauge fixing. Kill a literal transfer by checking one cycle on two links of a common plaquette. The conditional averages would have to erase every centered function and separate the two future halves. A residual interaction already obstructs that argument. Even contraction of a heat-bath sampler would require a separate relation to physical time.
