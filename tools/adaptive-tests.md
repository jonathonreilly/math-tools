---
name: A short common model for adaptively chosen tests
does: Converts a correlation detector into a fixed finite linear model controlling an average of worst-case tests.
use_when: The test is allowed to depend on the shift or boundary data and one exceptional set must work for all tests.
kind: comparison
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — derived the dual thresholds, sampling count and order of quantifiers. The nilsequence inverse input is taken as cited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quasipolynomial-Bounds-for-Arithmetic-Progressions-September-23-2026/paper.pdf Appendix, Shift comparison, Modeling and a common anchor
found: 2026-12-27
---

## Statement

PROVED. On a finite probability space with positive atom masses use $\langle f,g\rangle=\mathbb E f\bar g$. Let $X$ be a seminorm with $X(v)\le K\|v\|_1$, $M,K\ge1$, $0<\tau<1$, $\beta>0$. Let $\mathcal S$ be a nonempty compact set of functions of sup norm at most one closed under multiplication by scalars of modulus at most one. Suppose
$$\|\psi\|_\infty\le K/\tau,\quad X(\psi)\ge\tau/M^2
\quad\Longrightarrow\quad\max_{Q\in\mathcal S}|\langle\psi,Q\rangle|\ge\beta.$$
Every $\|b\|_\infty\le M$ then has $b=\sum_{i=1}^\ell c_iQ_i+e$ with $Q_i\in\mathcal S$, $\sum_i|c_i|\le2/\beta$, $\ell\le1+4K^2/(\beta^2\tau^2)$ and $X(e)\le2\tau$.

Use $X(e)=\mathbb E_h\sup_{L\in\mathcal L}|\mathbb E_n e(n)B(n+h)L(n)|$ on a finite group for $|B|\le K$, $|L|\le1$. CHECKED. For any $0<\zeta<1$, outside one set of shifts of fraction at most $\zeta$, the error is at most $2\tau/\zeta$ for every test simultaneously.

## Why it works

PROVED. Separate $b$ from $(2/\beta)\operatorname{conv}\mathcal S+\{X\le\tau\}$. Normalize the separating functional so that $(2/\beta)\sup_Q|\langle Q,\psi\rangle|+\tau X^*(\psi)=1<\operatorname{Re}\langle b,\psi\rangle$, where $X^*$ is the supremum of the absolute pairing on $X\le1$. Point masses give the required sup bound. CHECKED. $\|\psi\|_2>1/M$ and $X(\psi)X^*(\psi)\ge\|\psi\|_2^2$ force the detector, contradicting the normalization. Sample the convex part with replacement. The scaled mean has expected squared $L^2$ error $\le4/(\beta^2\ell)$, so rounding $4K^2/(\beta^2\tau^2)$ up pays another $\tau$ in $X$.

PROVED application. Include all translates of admissible tests **inside** the supremum. After aligning phases, Cauchy–Schwarz at $n+h$ produces correlations of a derivative against two translated tests. A CITED quantitative inverse theorem supplies the detector. Translating a representative past a wrap no longer requires a separate exceptional set.

## Limits

The model depends on $b,B$ and the test family. Reversing the supremum and average weakens the conclusion. A detector constant tending to zero loses both coefficient and length control. Finite approximation to a continuous field space needs uniform constants and a passage to the limit.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · For a finite approximation of a blocked boundary, take the supremum over normalized gauge-invariant probes inside the exterior average. Try a dictionary of bounded physical loops. Find a bounded fluctuation invisible to these loops with large conditional pairing to disprove detection. Untested for a blocked law. Even success in this seminorm requires a further trace estimate.
- Quantitative multiple recurrence (2026-12-27) · ARGUED · Seek one exceptional set for a shift-dependent family of lower-degree tests. Check closure under paired translates before attempting the detector. Open.
