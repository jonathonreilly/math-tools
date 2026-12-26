---
name: One scalar detector from a hierarchy of list norms
does: Force a persistent single test from a lower norm and uniformly bounded signed sums, then force growth if the tests are compatible.
use_when: Detection could escape to later test classes or spread over many small coefficients within one class.
kind: concentration
field: Banach space theory
status: proved
checked: Codex checked the disjoint mass argument, exponent interpolation and sign averaging with nonzero cross terms.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bi-Lipschitz-Absorption-of-c0-Without-a-Linear-Copy-of-c0-September-26-2026/paper.pdf §6.1–6.2, molecule norm and duality, §7.1–7.2, detectors and growth
found: 2026-12-26
---

## Statement

PROVED. In a real Banach space Z suppose
$$
 \|m\|^2=\sum_d\alpha_d\sigma_d(m)^2,\qquad
 \sigma_d(m)=\sup_{(u_j)\in\mathcal A_{\mathcal L,C}}
                 \left(\sum_j|u_j(m)|^p\right)^{1/p}.
$$
Here $d=(\mathcal L,C,p)$ ranges over a countable collection of test classes, positive integers C and all $p=1+1/k,\ k\ge1$. Weights are positive. Each admissible collection consists of finite lists of continuous linear tests in that class, independent of p. In the paper, tests are functions on a ball paired with mass-zero molecules, admissibility means every signed sum has Lipschitz constant ≤ C, and $\alpha_d=2^{-d}/C^2$ after enumeration.

Suppose $\|m_i\|\ge r>0$ while every finite signed subsum has norm ≤ M. Then $m_i\rightharpoonup0$ and on a subsequence there are $F_i$ in **one** class with $|F_i(m_i)|\ge\delta>0$. If any such subsequence has every finite list of its detectors admissible for one common C, then for each finite H some signs give
$$
 \left\|\sum_{i\in H}\epsilon_i m_i\right\|\ge
 \sqrt{\alpha_{(\mathcal L,C,2)}}\,\delta\sqrt{|H|},
$$
a contradiction.

## Why it works

CHECKED. Matching signs to any functional makes its scalar evaluations absolutely summable. If all fixed seminorms vanished along the sequence, pass to disjoint intervals of d carrying at least $r^2/4$ squared mass apiece. In the random signed sum each seminorm squared has expectation at least its value squared on any chosen summand by convexity and evenness. Sum on those intervals to contradict $M^2$. Thus some d detects at level a>0. Take an admissible list attaining at least $a/2$, and the same class and C with $p'<p$. Its $p'$-norm is ≤ $B=M/\sqrt{\alpha_{d'}}$, so the largest entry is at least
$$
 \delta=((a/2)^p/B^{p'})^{1/(p-p')}.
$$
For compatible detectors, average squares at $p=2$. The cross terms in the signs cancel and the sum of all squared pairings dominates its diagonal, even if off-diagonal pairings are large.

## Limits

The norm identity must hold after completion. The exponent comparison needs the same admissible lists. The bound on $\delta$ can be tiny and depends on the selected class. [Nested plateaux](nested-plateaux.md) address compatibility separately. I did not verify every class in the paper.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Open as a diagnostic for diffuse spectral weight. For positive normalized excited weights $x_i$, large total trace need not give one large mode. The analogous upgrade from $\ell_1$ would need a uniform smaller power sum, e.g. $\sum\sqrt{x_i}$, already a shorter-time heat trace. Test N weights $1/N$. Total is 1 and the smaller power sum diverges. No such input for Wilson is supplied.
