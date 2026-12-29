---
name: Concentration charged to interleaved martingales
does: Bounds a sum after adaptive selection by the number of bounded processes and the entropy cost of selection.
use_when: Many steps touch the same processes and every observation updates at most one of them.
kind: concentration
field: High-dimensional probability
status: proved
checked: CHECKED by Codex by expanding the one-step product and applying the entropy inequality to both signs.
source: https://hexagonmath.org/2612.07645v1 §3, equations (3.5)–(3.6), p. 14
found: 2026-12-28
---

## Statement

**PROVED** with bound 7 in the paper. **CHECKED** with general bound \(B>0\). For each fixed parameter \(w\), take up to \(h\) martingales on the same finite filtration, starting at zero and bounded in absolute value by \(B\). Pad by zeros before opening and freeze after closing, requiring the padded processes still to be martingales. At most one changes per update, almost surely. For the sum \(S(w)\) of final values,
\[
E e^{\lambda S(w)}\le e^{h B^2\lambda^2},\qquad |\lambda|\le 1/(2B).
\]
For a jointly measurable family, a fixed prior \(P\) independent of the history, fixed \(0<\lambda\le1/(2B)\), \(0<\delta<1\), with probability at least \(1-\delta\) every history-dependent \(Q\ll P\) satisfies
\[
\left|\int S(w)dQ\right|\le h B^2\lambda+[D(Q\|P)+\log(2/\delta)]/\lambda .
\]

## Why it works

**CHECKED.** The product \(\prod_i(1+\lambda Y_i)\) stays a mean-one martingale. Its change is linear in the increments because every mixed product vanishes pathwise. Thus even the index of the change need not be known beforehand. Use \(\log(1+x)\ge x-x^2\) for \(|x|\le1/2\) on the final values alone. Integrate the exponential over the prior, apply Markov to each sign and use Jensen with the density ratio \(dP/dQ\) on the support of \(Q\). A fixed entropy budget permits optimizing \(\lambda\) in advance.

## Limits

**CHECKED.** Do not count repeated observations as separate processes. Simultaneous changes introduce mixed increments. Two copies of a single fair sign already make the product's expectation exceed one. Choosing the exponential parameter after inspection requires its own uniformity argument. The paper's noisy reconstruction errors were not audited here.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, open as a cost estimate.** Try a sequential exposure of centered conditional contributions from disjoint slabs. At the first shared boundary, check whether revealing one link changes two posteriors. If it does, this product proof fails. Even when it works one needs \(hB^2\) and the direction-selection cost controlled in physical units, plus a separate non-Abelian cancellation.
