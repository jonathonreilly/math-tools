---
name: A squared residual bound for transfer purity
does: Pay the square of uncoupled separator mass times a weighted cost for its downstream effect.
use_when: Two mixtures of the same interior kernel agree on much of their wall law and direct coupling loses a power.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: CHECKED by hand as a local adaptation. Lean checked the positive linear sum implication and selected product arithmetic.
source: https://doi.org/10.5281/zenodo.25651325 pp. 7, 9, Lemma 4.2 and Proposition 6.2 for inspiration only, local derivation in work/transfer.md
found: 2026-12-26
---

## Statement

CHECKED local result. Let \(M(x,y)\ge0\) be a real symmetric Hilbert–Schmidt kernel on a standard probability space with \(\int M^2=1\) (pointwise square). Put \(r(x)=\int M(x,y)^2dy,\ p_x=M(x,\cdot)^2/r(x)\) on positive rows. Suppose \(p_x=\int K_w\,d\mu_x(w)\) for probability densities \(K_w\) and wall laws \(\mu_x\) on a standard Borel space. Draw \(x,x'\) independently from \(r\). Put \(d=\|\mu_x-\mu_{x'}\|_{\rm TV}\). For \(d>0\) choose any measurable coupling \(\gamma\) of the two normalized Jordan parts of their difference. Then
\[
 1-\mathrm{Tr}(M^4)\ \le\
 E_{x,x'}\min\left\{1,\ d^2 E_\gamma \int
 \frac{(K_w-K_{w'})^2}{p_x+p_{x'}}\,dy\right\}.
\]
Use zero on null denominators and zero cost for \(d=0\). The fourth power is operator composition.

## Why it works

CHECKED. Expanding the trace gives the mean squared affinity \(F^2\) of the two output densities. For each pair,
\(1-F^2\le 2(1-F)=\int(\sqrt{p_x}-\sqrt{p_{x'}})^2\).
Rationalize the difference and drop the nonnegative cross term in the denominator. The numerator before squaring is \(d E_\gamma(K_w-K_{w'})\). Jensen now gives the bound. The cited paper uses signed parts in dynamics and a wall coupling separately. This trace application is a reader derivation.

CHECKED sequential variant using the library entry slice-affinity. For finitely many output blocks with product reference, let \(P,Q\) be the two prefix densities before a block. At a common prefix condition each wall law on that prefix and retain a statistic sufficient for the common next-block kernel. Write \(C\) for the **unclipped** next-block price in the display. Then \(1-F^2\) for a pair of rows is at most
\[
 \min\{1,\ \sum_{\rm blocks}\int \sqrt{P Q}\,\min(2,C)\}.
\]
Use zero off common support. Indeed the integral of the next conditional affinity deficit with this weight equals the decrement of prefix affinity. Twice the deficit is at most \(C\) and at most two. Sum and use \(1-F^2\le 2(1-F)\). The price estimates the loss through the wall, an additional input to the prefix identity. [Lean pair inequality](../work/2026-12-26/b22/Wall.lean) assumes normalized positive sums and the cleared residual and cost identities. [Product check](../work/2026-12-26/b22/Product.lean) covers the telescoping implication and threshold arithmetic. The probabilistic construction is by hand.

## Limits

One may clip **after** the conditional average. Clipping individual pairs inside that average needs another proof. A rare output or excessive wall information can make the bound useless. A dimension-free cost would need model-specific estimates. See [the tests and failure modes](../work/2026-12-26/b22/transfer.md).

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open. At even side use two interior cuts separating the opposite slices of the periodic rectangle and retain their joint wall law. A bound at most \(1/1501\) for each of the four successive doublings suffices. CHECKED a failure even with independent informative wall bits. In the [512-channel test](../work/2026-12-26/b22/transfer.md#which-wall-should-be-coupled) the best clipped whole-wall price is \(1-2^{-512}\) while the sequential price is at most \(1/2048\). On a Wilson slice try [conditioning on the staples](staple-trace.md) for one unused link at a time. Reject if the resulting expected sum grows with the slice area.
