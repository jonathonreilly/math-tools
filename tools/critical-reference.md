---
name: Uniform short-time control under concentrated perturbations
does: Get a common small time for frozen parabolic trajectories by approximating the datum before shrinking the interval.
use_when: The singular coefficient lies in a bounded critical norm ball whose restrictions need not become uniformly small.
kind: bound
field: Parabolic evolution equations
status: proved
checked: Codex checked the Hölder weights and derived the explicit uniform bound from the assumed linear estimate.
source: https://arxiv.org/pdf/2612.41147v1 §§2.2 and 3.3, (2.8), (3.19)–(3.22), Lemma 3.12, pp. 15–16
found: 2026-12-26
---

## Statement

PROVED given a linear estimate (CITED in Theorem 2.11). Here is the sufficient form. Let $1<p<\infty$, $0\le\kappa<p-1$, $0<\gamma<1-(1+\kappa)/p$, $1/q=1/p+\gamma$. Take densely embedded Banach spaces $X_1\hookrightarrow X_0$, trace space $E=(X_0,X_1)_{1-(1+\kappa)/p,p}$ by real interpolation and intermediate space $X_\gamma$. On $[0,T_0]$ take strongly measurable operators with $\|A(t)\|_{X_1\to X_0}\le C_0$, $\|B(t)\|_{X_1\to X_\gamma}\le C_0 b(t)$ and $\|b\|_{L^{1/\gamma}}\le K$. Suppose the linear problem $w'+(A+B)w=f+g$ is well posed with the uniform estimate for $0<T\le T_0$
\[
\|w\|_{C([0,T];E)}+\|w\|_{L^p(t^\kappa;X_1)}
\le C[\|w(0)\|_E+\|f\|_{L^p(t^\kappa;X_0)}+\|g\|_{L^q(t^{\kappa q/p};X_\gamma)}].
\]
For fixed $u\in E$ the homogeneous solution $z(0)=u$ has $\|z-u\|_{C E}+\|z\|_{L^p(t^\kappa;X_1)}\to0$ uniformly in that family as $T\downarrow0$.

## Why it works

CHECKED. Subtract a constant $\xi\in X_1$. The forcing terms are $-A\xi,-B\xi$. In the second, write $t^{\kappa/p}b(t)\|\xi\|_1$ and use Hölder with $1/\gamma,p$. The sum of target norms is at most
\[
(1+C)\|u-\xi\|_E+(1+CC_0(1+K))\|\xi\|_1 (T^{1+\kappa}/(1+\kappa))^{1/p}.
\]
Pick $\xi$ first by density, then shrink $T$. The small strong norm is what makes critical interpolation products small in the subsequent fixed-point argument.

## Limits

The constant in the linear estimate must already be uniform. The bound on $b$ alone does not give uniform smallness on short intervals, as $b_\epsilon=\epsilon^{-\gamma}1_{(0,\epsilon)}$ shows. Bounded sets of data need uniform approximation, for instance via compactness. The reference-operator extrapolation and nonlinear continuation theorems were not checked here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, untested. For a gauge-fixed smoothing construction try a single dense approximant for each fixed continuum test against all cutoffs. First check the coefficient norm and the linear estimate in the same gauge. A family requiring ever higher frequencies to approximate one datum kills the uniform time argument. Short-time continuity alone cannot force spectral contraction.
