---
name: Hiding a mixed response by parity conditioning
does: Turn rare access to all input regions and a high Fourier coefficient of the target into a logarithmic risk lower bound.
use_when: A few paths probe separated sites but the desired functional couples more sites than any typical sample visits.
kind: counterexample
field: Statistical inverse problems
status: proved
checked: CHECKED by hand the likelihood cancellation, testing constant and pairing count. PDE pulse construction not verified.
source: https://hexagonmath.org/2612.09458v1 §§4.1,4.3–4.4 pp. 13,16–17
found: 2026-12-29
---

## Statement

PROVED as used in the paper. CHECKED general version. For each small \(h>0\) let one observation have a density \(p_\xi\) under signs \(\xi\in\{\pm1\}^m\) with a common dominating measure. Off an event of probability at most \(Ce^{-c/h}\) under every sign, suppose for almost every observed datum the density as a function of signs omits at least one sign (possibly datum-dependent). Let \(F_h\) be a target on signs with \(|2^{-m}\sum_\xi F_h(\xi)\prod_i\xi_i|\ge a h^l,\ a,c,l>0\). In the model of \(n\) independent draws with fresh latent signs from the same unknown mixing law, estimating its mean of \(F_h\) has worst expected absolute error at least \(a h^l(1-nCe^{-c/h})\). A class containing these alternatives at \(h=c/(2\log n)\) thus has a logarithmic lower bound.

## Why it works

CHECKED. Uniform signs conditioned on opposite parities give identical mixture densities off the event by flipping an unused sign. Total variation for \(n\) draws is at most \(nCe^{-c/h}\). The target difference is twice the top Fourier coefficient. Integrate the triangle inequality on the common part and halve. PROVED in the tracer application, \(m>b\) short separated pulses force one of \(b\) tracks to visit two regions to see all signs. Early stirring makes a quadratic response. In its \(q\)-th power with \(m=2q\), the top coefficient from pair terms is \(q!\) times the sum over perfect matchings of pair products. A common leading sign prevents cancellation.

## Limits

The fixed target class must contain the alternatives at the selected h. Resampling signs once per draw is essential. Geometric separation alone does not prove the target response or its sign.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested as a falsifier. Test a proposed local Wilson certificate against two parity mixtures of distant insertions with identical proper marginals. It matters for S1a only if both preserve the assumed transfer and gauge constraints and their finite-volume defects separate. Arbitrary mixtures alone cannot refute a Wilson estimate.
