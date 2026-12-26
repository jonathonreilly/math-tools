---
name: No flux at infinity by averaging linearized primitives
does: Proves uniform conservation at an open end from an integrated bound along an interpolation of curves.
use_when: Two solutions have different diffusion coefficients and a pointwise bound on the interpolation derivative is unavailable.
kind: local-to-global
field: Geometric flows
status: proved
checked: CHECKED by Codex for the first variation, cutoff maximum principle and order of limits
source: https://arxiv.org/pdf/2612.41310#page=15 (§5, Proposition 5.2, Lemma 5.3, Theorem 5.4 and Appendix B, Proposition B.2)
found: 2026-12-26
---

## Statement

**PROVED (isolated cutoff argument).** Fix $T<\infty$ and $q_0\in\mathbb R$. For each large $M$ let regular smooth plane curves $Y_\lambda(q,t)$ on $[q_0,M]\times[0,T]$ evolve by $Y_t=Y_{ss}+\beta Y_s$, $s$ arclength, for $0\le\lambda\le1$. Put $D=\partial_t-\partial_s^2-\beta\partial_s$ with time derivative at fixed $q$. Let $Dh_\lambda=0$ with $h_\lambda$ of class $C^{2,1}$, measurable in $\lambda$, and assume
$$\int_0^1\int_0^T\sup_q |h_\lambda|\,dt\,d\lambda\le C$$
uniformly in $M$. Assume $h_\lambda(q,0)\to L$ uniformly in $\lambda,M\ge q$, and $W(q,t)=\int_0^1h_\lambda(q,t)d\lambda$ does not depend on $M\ge q$. For any large $K$ and any $R>0$, assume that for every sufficiently large $Q>K$ one can choose $H>Q$ so the time tracks at $K,H$ are each at distance at least $R$ from the track at $Q$ for every $\lambda$ and all sufficiently large $M>H$. Then $W(Q,t)\to L$ uniformly in $t$.

## Why it works

**CHECKED.** Centre $\chi=(1-|Y-x|^2/R^2)_+^2$ at $x=Y_\lambda(Q,t_0)$. Since $D|Y-x|^2=-2$, on $\chi>0$ one gets $D\chi+2|\chi_s|^2/\chi\le28/R^2$. At a positive spatial maximum of $\chi w$ the cross term equals $2w|\chi_s|^2/\chi$. For $w=\pm(h_\lambda-L)-\epsilon$ the initial and lateral products are nonpositive on $[K,H]$ once $K$ is large. Integrate the maximum bound in time and then in $\lambda$ to obtain $|W(Q,t_0)-L|\le\epsilon+28(C+T|L|)/R^2$. Let $R$ grow after choosing $K$.

In the paper $u_t=\partial_q f[u]$ in moving area coordinates. Set $P=\int_{q_0}^q u+\int_0^t f[u](q_0,s)ds$. For an ordered family of solutions, $h=\partial_\lambda P$ has $h_s=\det(Y_s,\partial_\lambda Y)$. Differentiating gives the angle variation plus the motion of the chart, exactly $h_t$. Monotonicity $h_q\ge0$ controls oscillation in the integrated estimate.

## Limits

The track separation and uniform average cannot be omitted from this proof. I did not check all foliation, parabolic existence and Lipschitz approximation steps.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A parabolic evolution of an interpolated potential with intrinsic cutoff control is missing. Uniform convergence at infinity by itself gives no spectral rate.
