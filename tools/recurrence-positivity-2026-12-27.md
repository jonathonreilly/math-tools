---
name: Exact positivity by weighted recurrence
does: Promotes a uniform lower bound for separated sums with a diagonal cost to nonnegativity on a closed cone.
use_when: The signal can return coherently many times while the cost adds over individual visits.
kind: bound
field: Harmonic analysis and number theory
status: proved
checked: Checked the argument in Proposition 5.2 and the summable counterexample by hand. Arithmetic applications were not verified.
source: OpenAI, https://raw.githubusercontent.com/openai/math/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf#page=19, Proposition 5.2, pp. 19–20
found: 2026-12-27
---

## Statement

PROVED in the paper. For finitely many labels $g$ let $Z_g:\mathbb R\to\mathcal H$ be uniform limits of vector trigonometric polynomials on a real or complex Hilbert space. Let $q$ be a continuous real quadratic form, $W\ge1$ nondecreasing on $[1,\infty)$ and $\int_1^\infty dt/W(t)=\infty$. Fix $t_*\ge1$ and $1/W(t)\le b(t)\le2/W(t)$ for $t\ge t_*$. Suppose there are $X_*,C,\Delta,\epsilon$, with $C,\Delta>0$ and $\epsilon(t)\to0$, such that for every finite list $t_i\ge t_*$ with pairwise distances at least $\Delta$ and any labels, some $\|e_i\|\le\epsilon(t_i)$ satisfy
$$
q\left(X_*+\sum b(t_i)(Z_{g_i}(t_i)+e_i)\right)\ge-C\left(1+\sum W(t_i)b(t_i)^2\right).
$$
Then $q\ge0$ on the closed convex cone of the $Z_g(t)$.

## Why it works

Compactness of phase tori gives returns within each prescribed tolerance with bounded gaps. Select separated returns in successive intervals. The available total amplitude is unbounded by the integral test. Fill arbitrary finite proportions in successive stretches, with overshoot at most two apiece. The price is at most $C(1+2\sum b_i)$. Divide by $(\sum b_i)^2$, take arbitrarily late, large lists, then shrink the tolerance and use continuity and homogeneity.

## Limits

CHECKED. If $\int dt/W$ converges, $Z=1$, $q(x)=-x^2$, $X_*=e_i=0$ satisfy the list bound with $C=[2(1+\Delta^{-1}\int_1^\infty dt/W)]^2$ by summing the separated amplitudes. The conclusion fails. A bounded window has the same problem. Euclidean evolution need not recur. Positivity on generators alone does not imply positivity on their linear span.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. For pure point finite-volume $H\ge0$ on the centered space, take $Z_f(t)=e^{\mathrm i tH}f$, $q(f)=\langle f,(1-e^{s m}e^{-sH})f\rangle$, $s>0$. A list bound separately for each member of a dense set, allowing volume-dependent cost and holding the physical $m$ fixed, would exclude lower energies. Open. A light eigenvector on phase returns violates the bound quadratically. Test any proposed proof on it or on a free photon in a sufficiently large box.

