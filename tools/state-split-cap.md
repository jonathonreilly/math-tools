---
name: Sharp state extension by splitting a character
does: Compute the exact mass available to a new event from a family of probability upper bounds.
use_when: A new binary outcome must be disjoint from a growing ideal of events.
kind: counterexample
field: Quantum foundations
status: proved
checked: Codex derived necessity and sufficiency on the glued algebra and checked the separating trace calculation.
source: https://hexagonmath.org/2612.09445v1 Lemma on the models Y_n (lines 3001–3032), exact image theorem and limiting plane proposition (4077 ff.)
found: 2026-12-29
---

## Statement

**PROVED.** Let H be a partial Boolean algebra (Boolean operations inside compatible contexts), χ a map to {0,1} preserving these operations, and μ a normalized nonnegative state additive on disjoint compatible events. Embed H in H × {0,1} by h ↦ (h,χ(h)). A state restricting to μ and giving (0,1) mass p exists exactly for
\[
 0\le p\le1-\sup_{\chi(h)=0}\mu(h).
\]
It is unique. The same feasibility test applies when the product is pasted to another state space along this graph, the other state is fixed and restricts to μ, and all Boolean operations are inherited from one side or the other.

## Why it works

**CHECKED.** Splitting off (0,1) forces the value at (h,i) to be \(\mu(h)+p(i-\chi(h))\). Normalization and additivity follow termwise. The only danger is χ(h)=1, i=0. Taking complements gives exactly the cap. For the paper's rank-two projection witness in dimension eight take \(\rho=I/16+P_*/4\). It has trace one and \(\mathrm{tr}(\rho P)=1/8+\mathrm{tr}(P_*P)/4\) for another rank-two projection. The second trace is strictly below two except at equality of planes, by squared Hilbert–Schmidt distance. Thus any finite list missing the limiting plane leaves slack if other constraints do not bind.

## Limits

The difficult geometric input is to realize the prescribed lists and no stronger constraints at successive stages. The paper constructs these via a rotation orbit and overlapping product models. I did not verify the full finite presentation or the enumeration. Extra mixed operations can invalidate sufficiency.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · A warning for moment tests only. Check whether a proposed finite certificate has a uniform margin on the closure of its test family. Wilson states are not free pastings, so this example does not disprove a particular certificate.
