---
name: Weak measurement and a two-scale variational increment
does: Convert persistent variance to a better trial state while controlling its energy by double commutators.
use_when: A bounded score is convex under subdivision and its near-maximizers must fluctuate.
kind: multiscale
field: Quantum statistical mechanics
status: proved
checked: Codex checked the variance increment and the square root commutator estimate by hand
source: https://arxiv.org/abs/2612.34872 Lemmas 2–3 and (18)–(21), p. 3, Appendices H–I, pp. 12–14
found: 2026-12-22
---

## Statement

PROVED (specialized to one component here). For Hermitian \(J,D,H\) in finite dimension, \(\|J\|\le1,\ H\ge0\), unit \(\xi\) with variance of \(J\) at least \(b>0\), put \(d_O=\|[J,[J,O]]\|/16\), \(S=\langle D\rangle+a\langle J\rangle^2\), \(a>0\). One normalized state obtained by applying \(K_\pm=(I/2\pm J/4)^{1/2}\) satisfies
\[
 S'\ge S+ab^2/4-d_D,\qquad
 \langle H\rangle'\le4(\langle H\rangle+d_H).
\]

## Why it works

CHECKED. For \(p_\pm=\|K_\pm\xi\|^2\ge1/4\), the mean shifts obey \(p_\pm\Delta J_\pm=\pm\operatorname{Var}(J)/4\). Their weighted second moment is at least \(b^2/4\) since \(1/p_++1/p_-\ge4\). The mean disturbance of \(O\) is \(-\sum_\pm\langle[K_\pm,[K_\pm,O]]\rangle/2\). Applying \(M\mapsto KM+MK\) twice to each double commutator gives \([J,[J,O]]/16\). Each application cannot decrease the norm on Hermitian inputs, by testing an extreme eigenvector and using \(K\ge I/2\). Average the scores and use energy nonnegativity for each branch.

To use this across scales let \(M_m\) be nonempty uniformly bounded score suprema at energy tolerances \(\epsilon_m\to0\), positive for each \(m\). Choose \(k\) near \(\inf M_m\), then a large multiple \(m\) so the energy bound fits \(\epsilon_k\) and disturbance is below the fixed gain. If near-optimizers always have this variance and the block observables are arithmetic means over admissible subblocks, convexity forces a \(k\)-block above \(M_k\).

## Limits

The variance lower bound is the hard input. The paper uses three components and pays for disturbance of the others. Its low-energy variance estimate and graph enumeration were not independently verified.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), open only as a test for competing macroscopic order. Try a bounded block average of a gauge-invariant observable. Test whether variance stays positive on the very states alleged to violate the gap. Delocalized soft modes may have vanishing local variance, so excluding order alone cannot establish the gap.
