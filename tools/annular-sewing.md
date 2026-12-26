---
name: Exact symplectic sewing on an infinite annular chain
does: Corrects small transition errors on a doubly infinite chain without shrinking the final transverse radius with the chain length.
use_when: A neutral Fourier mode causes drift while positive and negative modes decay in opposite directions.
kind: multiscale
field: Several complex variables
status: proved
checked: Reader checked the period identity, signs of the two Fourier tails, conjugation and Newton scaling. The K3 chart constructions were not audited.
source: §6, exact sewing https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/build/sections/sewing.tex#L1-L371) | §6, period adjustment https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/build/sections/sewing.tex#L372-L436)
found: 2026-12-26
---

## Statement

PROVED · Write \(w\in\mathbb C/\mathbb Z,\ Y=\operatorname{Im}w,\ |p|<r,\ r>0\). Let \(0<h<1/8,\ L_j\ge1\) for \(j\in\mathbb Z\). On \(-2h<Y<L_j+2h\) times this disc take holomorphic maps into a complex surface with nowhere-zero holomorphic two-form pulling back to \(dw\wedge dp\). On \(|Y-L_j|<h\) consecutive maps \(\phi_j=\phi_{j+1}\circ F_j\) agree via degree-one holomorphic symplectic transitions \(F_j=(W,P)\) with \(P\,dW-p\,dw\) exact. Let \(J_j=(w+a_j(p),p)\) with \(a_j\) holomorphic, \(|\operatorname{Im}a_j+L_j|<h/8,\ |a'_j|\le A<\infty\). Assume \(J_j^{-1}F_j-\mathrm{id}\) admits periodic lifts of uniform sup norm \(\le e\).

There are \(e_*,b>0\) depending only on \(h,r,A\) and reserved margins such that \(e<e_*\) permits periodic symplectic corrections on smaller blocks reducing all transitions to shears \((w+\tilde a_j(p),p)\). They yield a period-one holomorphic symplectic immersion of \(\mathbb C\times\Delta_b\). Corrections and changes of shear tend uniformly to zero with \(e\), including fixed derivatives after further interior restriction.

## Why it works

CHECKED · For \((u,v)=J^{-1}F-\mathrm{id}\), exactness gives \(\bar v=-\int_0^1v u_w\,dw\). With margin loss \(\delta\) this is \(O(e^2/\delta)\). Solve \(H_w=-v+\bar v\) with zero mean. Unit Jacobian gives \(\partial_w(u-H_p)=-u_wv_p+u_pv_w-\bar v'\), leaving only \(\bar u\) and an \(O(e^2/\delta^2)\) remainder after subtracting \(X_H=(H_p,-H_w)\).

PROVED · Write \(T_j=-H_j\), continue \(w_{l+1}=w_l+a_l(p)\), and split by Fourier sign.
\[
G_j=\sum_{l\ge j}T_l^-(w_l,p)-\sum_{l<j}T_l^+(w_l,p).
\]
Then \(G_j-G_{j+1}\circ J_j=-H_j\). Use the lower boundary \(Y>L_{j-1}+\operatorname{Im}a_{j-1}(p)-s+\delta\) and upper \(Y<L_j+s-\delta\) for seam half-width \(s\). Each extra block gives distance at least \(1-\kappa\) if \(|\operatorname{Im}a_j+L_j|\le\kappa<1/4\). Thus the absolute sum costs at most \(Ce\sum_{n\ge1,q\ge0}e^{-2\pi n(3\delta/4+(1-\kappa)q)}\le C'e/\delta\).

CHECKED · Conjugate by the time-one flows of \(G_j\). Pulling the next flow across \(J_j\) replaces its generator by \(G_{j+1}\circ J_j\), cancelling the Hamiltonian term. Absorb \(\bar u\) into the shear. PROVED · With geometric margin losses, Cauchy and flow estimates give \(e_{n+1}\le B2^{qn}e_n^2\) for fixed \(q\ge6\). For \(x_n=B2^{q(n+1)}e_n\), this gives \(x_{n+1}\le x_n^2\). Start with \(x_0<1\). The surviving block heights stay bounded below.

## Limits

CHECKED · The symplectic translation \(p\mapsto p+\epsilon\) has period defect \(\epsilon\) and accumulates linearly. Recenter a new target by its period only if the recentered charts stay in a uniformly buffered region. A closed chain also has a global compatibility condition.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth a failure test on block matching. Project a proposed matching error onto invariant boundary channels and check that the unabsorbed projection is quadratic before estimating the other modes. Haar averaging alone leaves class functions, including winding traces. A first-order residual or loss of a uniform decay rate in the two directions kills the iteration. No symplectic model for the Wilson transitions is supplied. See coverage.md for the finite chain test.
- Analytic linearization of cocycles (2026-12-26) · ARGUED, untested. Check exactness of the flux and a fixed strip width first.
