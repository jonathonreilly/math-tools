---
name: A replica penalty for visits to separated pieces
does: Bounds simultaneous visits of a marked current cluster by a product of local pin sensitivities without counting sites.
use_when: A sum over visited points destroys the useful small-scale factor.
kind: bound
field: Random currents
status: proved
checked: Codex checked the signed test and the factors after conditioning. The replica identity is cited.
source: https://doi.org/10.5281/zenodo.25646201 §§2–3, pp. 2–3, Theorem 3.1
found: 2026-12-27
---

## Statement

**PROVED** On a finite zero-field Ising graph with finite couplings \(J_e\ge0\), a current has nonnegative integer edge counts \(n_e\) with weights \(\prod J_e^{n_e}/n_e!\) normalized at a fixed set of odd-degree vertices. For distinct \(x,y\) use the union of two independent currents with respective sources \(\{x,y\}\) and \(\varnothing\). Let \(W\) be the law of the component of \(x\) multiplied by \(\langle\sigma_x\sigma_y\rangle\), zero if there is no connection possible. Put nonempty sets \(P_i\) inside disjoint regions, each enclosed by a separating vertex shell \(S_i\). The regions with shells are disjoint, with no marks inside or on them and with interaction between interiors blocked by the shells. Let \(p_i^\pm\) be the probability of all plus on \(P_i\) given all \(\pm\) on \(S_i\), respectively. Then
\[
W(C\cap P_i\ne\varnothing\ \forall i)\le
2\prod_i [1-(p_i^-/p_i^+)^2].
\]

## Why it works

**CITED** For independent spin copies \(X,X'\), write \(S=(X+X')/2,\ T=(X-X')/2\). The replica identity integrates the expectation of a test of \(S\) on the graph with \(C\) deleted, extending \(S\) by zero there, against \(W\). The result is twice its full expectation weighted by \(T_xT_y\).

**CHECKED** Take the product of \(1-\mathbf1_{\{S=1\text{ throughout }P_i\}}/(p_i^+)^2\). A hit gives exactly one. On a miss the conditional mean is nonnegative since all-positive surviving shell and restoration of the missing ferromagnetic bonds maximize the all-plus probability. This uses association and monotonicity of plus-boundary spin moments. In the original graph the conditional means also have the displayed upper bounds by the minus boundary. Conditional independence multiplies the means on both graphs, and \(|T_xT_y|\le1\). Individual factors can be negative, so absolute values before conditioning would break the proof.

## Limits

**CHECKED** This bounds a measure of total mass \(\langle\sigma_x\sigma_y\rangle\). Dividing by a small correlation to obtain a probability can lose the gain. I did not verify the cited replica formula or the subsequent capacity and finite-field estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. First require a positive marked-component deletion identity and a common extremal boundary law. The sign of a general character prevents identifying its insertion with an ordinary hit indicator.
