---
name: Exponent shifts before a spinning contact limit
does: Reduce a polynomial transverse numerator to a finite sum of scalar three-point integrals before taking a singular limit.
use_when: In split signature the denominators are affine in the transverse variables and support collapses onto one branch.
kind: algebraic
field: Mathematical physics
status: conditional
checked: CHECKED the numerator reduction and scaling of all summands by hand. The scalar continuation prescription and distributional completeness were not verified.
source: https://arxiv.org/pdf/2612.39987 §3.2.1, (3.27)–(3.32), pp. 29–30, applications §§3.2.2–3.2.4
found: 2026-12-26
---

## Statement

PROVED algebraic reduction. CITED scalar integration prescription. Use independent real $z,\bar z$ in split signature. Write $u_{ij}=u_i-u_j$ and similarly for the other coordinates. On the three cyclic edges $e=12,23,31$ take $\bar z_e\ne0$, $X_e=2z_e\bar z_e-c^2u_e^2$, $c>0$, $z_{23}=-z_{12}-z_{31}$. Let $K_c(p)$ be the integral of $\prod X_e^{-p_e}$ over $dz_{12}dz_{31}$ with a common linear prescription respecting multiplication by $X_e$ and shifts of powers. For $m_e\ge0$ integers, the same integral with numerator $\prod z_e^{m_e}$ is
$$\sum_{0\le r\le m}K_c(p-r)\prod_e
 \binom{m_e}{r_e}\frac{(c^2u_e^2)^{m_e-r_e}}{(2\bar z_e)^{m_e}}.$$
This is an integrand identity. Use only where the integrated terms exist or jointly continue. Expand additional numerator powers of $X_e$ by shifting $p$ first.

## Why it works

CHECKED. Substitute $2\bar z_e z_e=X_e+c^2u_e^2$ before projecting onto coincident $z$'s. If the scalar prescription scales as $K_c(q)=c^{4-2\sum q_e}K_1(q)$, each summand has the same power $4-2\sum p_e+2\sum m_e$. Hence setting $z_e$ to zero in the numerator on the final support can destroy a leading term. The paper sums first, then multiplies by $c^{\sum\Delta_i-3}$ for its electric lower multiplet and reads the coefficient of $\delta(z_{12})\delta(z_{31})$.

## Limits

A unit test function sees no derivatives of delta. The reduction alone neither excludes them nor treats coincident barred variables, exceptional poles or a change of contour. The scalar formula is (3.31). Its time boundary value must be kept through cancellations.

## Tried on

- Yang–Mills (2026-12-26). No use seen for the Euclidean gap. The paper's Yang–Mills test concerns a massless cubic amplitude on a split-signature branch. It does not bound the transfer spectrum.
