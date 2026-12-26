---
name: Weighted entropy for constrained cascades
does: Turns a subextensive free-energy loss into uniform control of two-sample observables at every branching level.
use_when: The number of conditioning levels is unbounded and a hard constraint is cheap on average but rare under the unconstrained law.
kind: comparison
field: Spin glasses and probability
status: proved
checked: CHECKED by Codex by telescoping density ratios, counting shared edges once and deriving a direct bound on the mean. Bias existence taken from §8.
source: https://github.com/openai/math/blob/25d68c071b/preprints/All-temperature-pressure-for-orthogonally-invariant-Ising-spin-glasses-September-25-2026/paper.pdf §8, uniform replacement of a constrained block, and §2, marked cascade recursion
found: 2026-12-22
---

## Statement

**PROVED.** The argument uses the following finite-depth form. Take reference transitions \(K_i\) along a path after a common root draw, levels \(1\le i\le k\), with exponents \(0<\zeta_i\le1,\ \zeta_k=1\). Use terminal log payoffs \(U_k\) and \(V_k\), the latter equal to \(U_k\) on an allowed set and \(-\infty\) elsewhere. Recurse \(U_{i-1}=\zeta_i^{-1}\log K_i e^{\zeta_i U_i}\) and likewise for \(V\). Assume finite normalizers and integrable differences at all preceding levels under the relevant path laws. The two laws keep the root unchanged and use transitions
\(K_i^U=e^{\zeta_i(U_i-U_{i-1})}K_i\) and analogously for \(V\).
With \(L=E(U_0-V_0)\),
\[
 \sum_{i=1}^k \zeta_i^{-1} E_V D_{\rm KL}(K_i^V\|K_i^U)=L .
\]
Two paths sharing through any prescribed level \(j<k\), conditionally independent later, have joint divergence at most \(2L\) in the same direction.

**CHECKED consequence.** If a two-path statistic is the average of \(n\) independent variables in \([-1,1]\) under the unrestricted joint law for that split, its constrained mean differs by at most \(2\sqrt{L/n}\), uniformly over splits with this property.

## Why it works

**CHECKED.** Put \(\Delta_i=U_i-V_i\). On allowed paths the log transition ratio is \(\zeta_i(\Delta_{i-1}-\Delta_i)\). Its conditional mean is a divergence. Divide before summing and use \(\Delta_k=0\) there. Dropping the reciprocal weights only decreases the sum. The shared prefix costs once, each suffix twice in total. The centered statistic has log moment generating function at most \(t^2/(2n)\) by Hoeffding (CITED). Apply the entropy inequality with both signs and minimize \(2L/t+t/(2n)\).

**PROVED application.** For fixed positive rational group proportions and rational target means strictly between \(-1\) and 1 at attainable sizes, the paper uses independent Ising sites with a Gaussian field recursion of total variance bounded by \(H\). Set a group bias to attain its mean under the tilted kernels. Restrict the same terminal sum to the exact group counts without renormalizing the prior. Then \(L\le C(n^{3/4}+\sqrt n\log(n+1))\) uniformly in the depth and step weights. To see the cost, Jensen bounds \(L\) by the unrestricted expected terminal log-partition loss before drawing spins. Map each spin vector to the prescribed counts with \(E D=O(\sqrt n)\) flips. The energy loss costs at most \(2(E\|z\|^2 ED)^{1/2}\) for the terminal fields \(z\). A tilted Gaussian increment of variance \(v\) has moment bound \(\exp(t^2v/2+|t|v)\) by shifting a 1-Lipschitz payoff, giving \(E\|z\|^2=O_H(n)\). The flip mask costs at most \(n h(ED/n)\) in entropy for binary entropy \(h\).

## Limits

The log-ratio identity uses identical reference transitions and pure exclusion. A soft change adds the terminal payoff difference. Small loss per coordinate controls concentrated averages. It can leave an order-one log-partition defect completely uncontrolled.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open as a diagnostic only.** Compare nested laws of a seam with and without gluing. Test absolute continuity before applying entropy. Exact equality of two independent Haar links is a null event, so direct hard gluing fails. With positive reweighting keep the terminal correction and test whether the *total* loss stays bounded. A loss of order boundary area fails the pressure target.
