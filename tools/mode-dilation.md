---
name: Dilation of subtracted mode integrals
does: Reduce a sum of individually logarithmic responses to a scaling derivative of a single free energy.
use_when: Rates depend on momentum, a thermal factor depends on frequency over temperature and the same reference modes occur throughout.
kind: comparison
field: Transport theory
status: conditional
checked: Codex independently checked the derivative identities, boundary requirements and leading logarithm cancellation. The virial-to-response input and error bounds were not verified.
source: https://arxiv.org/pdf/2612.35669v1 §§IV.B–F pp. 7–12 (38), (55), (65)–(71), Fig. 2
found: 2026-12-26
---

## Statement

PROVED under the Gaussian model's reduction to (69). CHECKED analytic version. For $T>0$ take positive $C^1$ rates $\Gamma_m(q)$ on $q>0$, independent of $T$, finitely many constant weights $c_m$, $n=(e^{\omega/T}-1)^{-1}$ and $A_m=\arctan(\omega/\Gamma_m)$. Write $\int$ for $\int_0^\infty q\,dq/(2\pi)\int_0^\infty d\omega$. Form the **weighted sum before integrating**. Assume absolute integrability of the combined kernels and derivatives used below, domination locally in $T$ through two derivatives and vanishing integrated endpoint terms $q^2 n\sum c_m A_m$ in $q$ and $\omega n\sum c_m A_m$ in $\omega$. Set
$$\Omega=-\pi^{-1}\int n\sum_m c_m A_m,\qquad
 W=(4\pi)^{-1}\int n\sum_m c_m\frac{\omega(q\Gamma_m'-2\Gamma_m)}{\Gamma_m^2+\omega^2}.$$
Then $W=-(1-\tfrac12 T\partial_T)\Omega$, and for $s=-\partial_T\Omega$,
$$\partial_T W=(s-T\partial_Ts)/2.$$
In particular $\Omega=-a T^2[\log(T_0/T)+b]$ contributes exactly $aT$ to $\partial_T W$, independent of $b$.

PROVED within the paper's approximation. Identical diffusive layers in a common temperature gradient have rates $Dq^2+\kappa Dq(1\pm e^{-qd})$ with weights $1,1$ and the isolated rate $Dq^2+\kappa Dq$ with weight $-2$, for $D,\kappa,d>0$. The Gaussian part of the coefficient is $(\partial\sigma_2/\partial n_2)\partial_TW/e$. Its stated low-temperature $a$ is $1/[24(1+\kappa d)D]$.

## Why it works

PROVED. A gradient in source strength produces a derivative of the momentum delta function. At fixed mean momentum the two legs acquire opposite derivatives. For radial response factors $f,h$ multiplying the source divergence on each leg, the two-dimensional angular average leaves $q^2fh/2-q^3(hf'-fh')/4$. In the symmetric common-gradient case the paper instead evaluates the force via the equilibrium covariance at the midpoint. The virial term, the density correction and the kinetic scaling derivative combine into the numerator of $W$.

CHECKED. That numerator divided by the denominator equals $-q\partial_q A_m-2\omega\partial_\omega A_m$. Integrate the first term radially to get $2A_m$. Integration of $n\omega\partial_\omega A_m$ gives $(T\partial_T-1)\int n A_m$ with the other measures understood, since $\omega\partial_\omega n=-T\partial_T n$. Combining gives the claimed coefficients. Separately the dynamic subtraction in (66) reduces to $-yu^2/(y^2+u^2)^2$, of integral $-1/2$ on $y>0$ for each $u\ne0$. The missing endpoint at $u=0$ has measure zero.

## Limits

ARGUED. Keep endpoint fluxes with a hard cutoff. A small asymptotic error in free energy alone does not justify differentiation. Unequal gradients spoil the midpoint symmetry. The paper leaves additional real energy-transfer processes outside the Gaussian calculation. No conclusion about cancellation of those terms follows.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, open as a diagnostic. At fixed lattice coupling, $16F(D)-F(2D)$ annihilates a bulk $D^4$ term. A purported scale derivative must retain the boundary and winding contributions. Try a free massless lattice mode first. A surviving constant in $F$ contributes fifteen times that constant, even though all local bulk terms cancel. This cannot by itself distinguish weak U(1).
