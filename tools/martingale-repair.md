---
name: Positive martingale correction with exact loss
does: Repair a signed martingale at all times while attaining the minimum mean absolute error at every stopping time.
use_when: A signed coordinate is almost a probability and inactive coordinates must stay fixed at each update.
kind: comparison
field: Quantum information
status: proved
checked: CHECKED the conditional expectation, the zero case and the stopping-time optimality argument by hand.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/locc-fourth-power/locc-fourth-power.pdf Lemma 3.1, pp. 5–6
found: 2026-12-28
---

## Statement

PROVED. Let $Z_n$ be a uniformly bounded real discrete-time martingale with $Z_0\ge0$. There exists a martingale $W$ on the same filtration with $W_0=Z_0$, $0\le W_n\le Z_n^+$ and, for every almost surely finite stopping time $T$ and also for the terminal limit,
\[
\mathbb E|W_T-Z_T|=2\mathbb E Z_T^- .
\]
Here $Z^-=(-Z)^+$. A step on which all conditional outcomes keep $Z$ fixed also keeps $W$ fixed.

## Why it works

PROVED. Set $d_n=\mathbb E[Z_{n+1}^+\mid\mathcal F_n]\ge Z_n^+$ and $W_{n+1}=W_n Z_{n+1}^+/d_n$, taking zero when $d_n=0$. Induction gives the order and $W_n=0$ in the zero case. Conditioning gives the martingale property. Bounded convergence allows stopping and passage to the limit. The absolute error equals $Z_T^+-W_T+Z_T^-$.

CHECKED. Every nonnegative substitute $Y$ of the same mean satisfies $\mathbb E|Y-Z_T|=2\mathbb E(Y-Z_T)^+\ge2\mathbb E Z_T^-$. Thus one adapted repair is optimal simultaneously at all these times. If only one block of a pair of martingales can change at each predictable step, the product after separate repair is still a martingale.

## Limits

CHECKED. The procedure is not pointwise clipping. Once a branch reaches zero it cannot recover its original sign-changing evolution. Separate corrections need not sum to one pointwise. Without uniform integrability the equality at unbounded stopping times needs another argument.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · In a signed character expansion test whether the coefficients can be exposed as bounded martingales. If the expected negative part is order one per block, a positive comparison already costs too much. No such Wilson estimate here. Untested.
- Closure of local protocols in quantum information (2026-12-28). ARGUED · Test whether the terminal negative mass controls the distance to a nonnegative transcript. Simultaneous normalization remains open for this approach.
