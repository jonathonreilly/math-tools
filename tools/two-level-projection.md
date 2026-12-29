---
name: Interval elimination in a two-level spectrum
does: Reduce two alternative pooled spectral models to intersections of half-lines and discriminate them by the partner slope.
use_when: Only the lower branch is observed at several occupancies and some measurements are missing.
kind: comparison
field: Atomic spectroscopy
status: proved
checked: Codex checked both monotone inversions and the partner slopes by hand. Published data and numerical thresholds not redigitized.
source: https://doi.org/10.5281/zenodo.25654925 §§II–III pp. 1–3, equations (2)–(12), and partner-line test pp. 4–5
found: 2026-12-26
---

## Statement

PROVED in the specified model. For groups $B$ and observed positive integers $m$ let the two levels be eigenvalues of
$$b_m I+\begin{pmatrix}0&\sqrt{mA_B}\\\sqrt{mA_B}&\Delta_B\end{pmatrix},\qquad A_B>0.$$
Offsets $b_m$ are known. For the displacement $Y_m=b_m-f_{m,-}$ assume intervals $0<l_m\le Y_m\le h_m$ within each group. The following tests are necessary and sufficient, intersecting over **ordered** observed pairs $i,j$ within every group.

* Common $\Delta\ge0$, free $A_B$ — require $(l_i^2+\Delta l_i)/i\le(h_j^2+\Delta h_j)/j$.
* Common $A>0$, free real $\Delta_B$ — require $iA/h_i-h_i\le jA/l_j-l_j$.

For $u=Y_1$ the upper displacement $f_{1,+}-b_1$ is $u+\Delta$ in the first family and $A/u$ in the second, so strictly different $u$ give opposite orderings.

## Why it works

CHECKED. The characteristic equation gives $Y(Y+\Delta_B)=mA_B$. At fixed nonnegative detuning the inferred squared coupling increases with $Y$. At fixed positive coupling the inferred detuning decreases. All lower endpoints below all upper endpoints give exactly a nonempty local intersection. Pick one local parameter there independently per group. Inflating all error bars is monotone, allowing bisection.

## Limits

For $l_j=0$ take the second upper endpoint as infinite and require $h_j>0$, respecting strict positivity. An error box has no automatic probabilistic meaning. Additional levels, occupancy-dependent couplings or drifting backgrounds break the test.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no gap test. In a two-state variational truncation the partner sign could reject a shared mixing parameter. Add a third unresolved level first. A successful two-state fit would leave its contribution unconstrained.
