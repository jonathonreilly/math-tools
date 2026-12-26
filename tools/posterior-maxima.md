---
name: Sum of posterior running maxima
does: Charge adaptive choices among m possible endpoints only logarithmically even on a separately observed rare event.
use_when: The index and time of contact depend on hidden data but each endpoint likelihood has a known martingale marginal.
kind: concentration
field: Random walks in random environments
status: proved
checked: CHECKED by Codex using the crossing recursion and an explicit integrated tail bound. The full contact argument was not certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-directional-zero-one-law-under-strict-ellipticity-September-23-2026/paper.pdf §6 Lemma 6.1 and Proposition 6.2 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-directional-zero-one-law-for-finite-range-dependent-random-environments-October-5-2026/directional-zero-one-finite-range.pdf §6, maxima lemma and stopped prefix transfer
found: 2026-12-22
---

## Statement

PROVED. Let $m\ge1$ and let $w_i(e)$ for $e=1,\ldots,m$ be nonnegative martingales in **one** discrete filtration, $i\ge0$, with $\sum_e w_i(e)\le1$ almost surely. Put $A=\sum_e\sup_i w_i(e)$, $B=\log(m+1)$, $b=2B+1$. For $k=1,2,\ldots$,
$$\Pr(A>1+kb)\le2^{-k}.$$
Consequently $\mathbb E e^{cA/B}\le C$ and for any event $V$ of probability $p$ in any coupling preserving this path law,
$$\mathbb E[1_V A]\le CBp\log(e/p)$$
for universal positive constants, with value zero at $p=0$. Different endpoints may be evaluated at different, even nonadapted, times.

## Why it works

At any time let $a_e$ be the maximum so far, $w_e$ the present value. Integrate the conditional crossing bound $w_e/u$ from $a_e$ to one. The expected total remaining increase is at most $\sum_e w_e\log(1/w_e)\le B$ by adding a missing coordinate. Zero coordinates stay zero. A jump of the sum is at most one. At a strict crossing the next threshold therefore needs more than $2B$ additional increase. Conditional Markov halves the probability each time. Split over finite crossing times, then take a limit.

CHECKED. Integrating the tail against $1_V$ gives at most $p(1+b\lceil\log_2(1/p)\rceil)+2bp$ for $p>0$. No independence of $V$ was used. The application freezes the original endpoint posterior at a deterministic slab exit rule and transfers **its stopped path distribution**. Recomputing it after environment disclosure would invalidate this argument.

## Limits

This controls a sum with at most one selected value per endpoint. Continuous endpoint sets need a discretization error analysis. CITED antecedents for maximal inequalities and entropy are discussed in §6 of the iid paper. The useful feature is transfer to an event outside the original filtration.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Use the eight spatial electric parity labels of a three-torus with three binary fluxes only if a positive joint law with an interface exposure is constructed. For rare seam failures of probability $p$, the endpoint cost would then be $O(p\log(e/p))$ independent of mesh. Kill if twist weights are signed, several crossings must be paid for each label, or the neutral sector itself retains slow states. This is an error budget, with no estimate of $p$.
