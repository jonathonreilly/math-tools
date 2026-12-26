---
name: Computing corner weights by a positive partition
does: Evaluate a crossed-product corner on every extended trace by a finite positive identity.
use_when: Fourier cancellation would require subtracting infinite values and the action admits small disjoint translates.
kind: algebraic
field: Operator algebras
status: proved
checked: Codex checked convolution, fullness and the finite positive identities and extended the calculation to free proper actions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026.pdf §8.2, explicit trace-normalized corner
found: 2026-12-22
---

## Statement

**PROVED.** For \(\alpha_n f(t)=f(t-n)\) let \(E=C_0(\mathbb R)\rtimes_\alpha\mathbb Z\) with implementing unitary \(v\). Take real nonnegative compactly supported continuous \(\eta\) positive on \([0,1]\), put \(\zeta(t)=\eta(t)/\sqrt{\sum_n\eta(t-n)^2}\), and set
\[
 p=\sum_{n\in\mathbb Z}\zeta\,\alpha_n(\zeta)v^n.
\]
This finite sum is a full projection, \(pEp\simeq C(\mathbb R/\mathbb Z)\). For any C*-algebra \(R\), \(a\in R_+\) and extended tracial weight \(\omega\) on \(E\otimes_{\min}R\),
\[
 \omega(p\otimes a)=\omega(\zeta^2\otimes a).
\]
If the restriction is Lebesgue measure times a trace \(\nu\) on \(R\), this equals \(\nu(a)\), including infinity.

## Why it works

**CHECKED.** The squared translates sum to one, hence \(\int\zeta^2=1\). Reversing the coefficients gives self-adjointness. Convolution for each coefficient of \(p^2\) introduces just the sum of those squares. Choose real continuous bumps \(q_i\) with supports of diameter less than one and squared sum one on \(\operatorname{supp}\zeta\), by normalizing a finite cover there with a cutoff. Thus \(\sum q_i^2p=p\), while \(\sum q_ipq_i=\zeta^2\) since every nonzero translation is eliminated term by term. Put \(y_i=q_ip\otimes a^{1/2}\). Then
\[
 \sum_i y_i^*y_i=p\otimes a,\qquad
 \sum_i y_i y_i^*=\zeta^2\otimes a.
\]
Only finite positive additivity and the trace identity are used.

The ideal contains \(\zeta^2\) and all translates, hence every compactly supported coefficient. Periodic functions multiply \(p\) injectively since every orbit sees nonzero \(\zeta\). Compressing \(fv^n\) gives a periodic multiple of \(p\) with multiplier \(\sum_j \alpha_j(\zeta f\alpha_n(\zeta))\), giving surjectivity by density.

**CHECKED — extension.** The trace identity and fullness work verbatim for a discrete group acting freely and properly on a locally compact Hausdorff space with compact quotient, given a compactly supported real \(\zeta\) with squared translates summing to one. Properness leaves only finitely many translates meeting a compact neighborhood. Freeness permits shrinking it to avoid all nonidentity translates. Cover the compact support by these neighborhoods for the same finite partition. Convolution uses \(\alpha_g\alpha_{g^{-1}h}=\alpha_h\), so commutativity is unnecessary.

## Limits

At a fixed point the annihilating partition can fail. For the trivial action of a nontrivial finite group on a point, constant \(\zeta=|G|^{-1/2}\) gives the group average projection. Its value in the trivial character is one while the identity coefficient is \(1/|G|\).

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed for direct gauge averaging.** Local gauge symmetry has stabilizers, including central transformations acting trivially. The finite-group test above already blocks this trace substitution without controlling the stabilizers.
- **ARGUED — classifying stabilized algebras (2026-12-22), worked in §8.** The line model with Lebesgue trace becomes a point model with the exact trace by passing to this corner and inserting the constant function on the circle.
