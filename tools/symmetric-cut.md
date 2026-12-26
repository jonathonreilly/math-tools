---
name: Large compression from a symmetric state seminorm
does: Turn small two-sided density-weighted error into operator-norm control after removing little state mass.
use_when: The state is nontracial and only a symmetric Hilbert–Schmidt estimate survives averaging.
kind: comparison
field: Noncommutative integration
status: proved
checked: Codex checked the polar decomposition, lost-mass estimate and two-dimensional failure of the one-sided inference.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §2.1, proof of the lemma for the corner without central functionals
found: 2026-12-22
---

## Statement

**PROVED** inside the cited proof. Let \(\varphi\) be a normal state on a von Neumann algebra, \(h\) its density in Haagerup \(L^1\) (ordinary density matrix in finite dimensions), and \(y=y^*\) of norm at most 2. If \(t=\|h^{1/4}yh^{1/4}\|_2\), then for \(0<\varepsilon<1\) there exists a projection \(q\) in the algebra with
\[
 \|qyq\|\le\varepsilon/2,\qquad
 \varphi(1-q)\le(1+36/\varepsilon^2)t .
\]
No centralizer assumption on \(y\) and no faithfulness required.

## Why it works

**CHECKED** by hand modulo the **CITED** Powers–Størmer inequality and noncommutative Hölder. Put \(\xi=h^{1/2}\) and \(\psi(z)=\varphi(yzy)\), with density \(k=yhy\). Polar decomposition gives \(k^{1/2}=y\xi u^*\) for a partial isometry. Thus
\(0\le\operatorname{Tr}\xi k^{1/2}\le\|\xi y\xi\|_1\le t\).
Take \(q_0\) supporting the positive part of \(\varphi-\psi\). The sum of the two testing errors is
\[
 \varphi(1-q_0)+\psi(q_0)
 =\tfrac12(\varphi(1)+\psi(1)-\|\varphi-\psi\|)
 \le\operatorname{Tr}\xi k^{1/2}.
\]
The first cut makes \(\|q_0yq_0\xi\|_2\le\sqrt{\psi(q_0)}+2\sqrt{\varphi(1-q_0)}\le3\sqrt t\). The second cut is the spectral projection for \([-\varepsilon/2,\varepsilon/2]\) of \(q_0yq_0\) **inside** that corner. Markov costs at most \(36t/\varepsilon^2\).

## Limits

For \(h=\operatorname{diag}(1,0)\) and \(y\) interchanging the two coordinates, \(t=0\) but \(\|y\xi\|_2=1\). The first cut really changes the accessible operator. Even a faithful state need not see a growing tail uniformly. I did not rebuild Haagerup integration.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), worth testing only with a tail bound.** For a noncommuting error between a blocked evolution and a reference, use the normalized thermal density at positive physical time. First bound the thermal weight of a hypothetical slow mode below uniformly, then check whether its removal is affordable. Without that lower bound, \(h=\operatorname{diag}(1-\eta,\eta)\) and \(y=E_{22}\) give \(t=\sqrt\eta\) while the bad eigenvalue stays one. For an error commuting with the density use ordinary spectral Markov directly.
- **ARGUED — quantitative almost-commutation (2026-12-22), untested.** Apply to a self-adjoint multiple of a commutator. Check separately the leakage across the cut before inferring anything about the commutator of the compressed factors.
