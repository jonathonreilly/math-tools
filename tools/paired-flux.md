---
name: Switching a square completion by the relative test amplitude
does: Combine two complementary energy estimates with a common boundary flux and no interface measure.
use_when: Two copies meet at a face, the natural comparison fails for comparable amplitudes, and a mixed field restores positivity.
kind: comparison
field: Geometric analysis
status: proved
checked: Codex by hand, the weak identity and the gradient constant
source: https://hexagonmath.org/2612.08140v1 §14 scalar flux comparison, especially Switching the flux
found: 2026-12-26
---

## Statement

PROVED, abstracted from the section calculation. On a smooth Riemannian manifold take smooth vector fields $E,Z$, scalar $R$, $0\le t<1$ smooth, $F_1=E-Z/2,\ F_2=-E-Z/2,\ Y=tE-Z/2$. Define
$$
 h_F=R/2-|F|^2-2\operatorname{div}F,\quad H(z)=((1+z)h_{F_1}+(1-z)h_{F_2})/2 .
$$
Suppose $H(z)\ge0$ pointwise for $t\le z\le1$, and $h_Y\ge0$. For smooth real $v,w$ put $W=v^2+w^2>0,\ A=v^2-w^2$. Then
$$
 4(|dv|^2+|dw|^2)+RW/2=
 \operatorname{div}(2\max(A,tW)E-WZ)+\mathcal R
$$
weakly with $\mathcal R\ge0$. If also $|E|^2\le75h_Y$, then $|2\nabla v-vF_1|^2\le150\mathcal R$. At a face with $v=w,\ t=0$ and $Z$ tangent, the normal flux vanishes.

## Why it works

CHECKED. Use $|2\nabla f-fF|^2+f^2 h_F+2\operatorname{div}(f^2F)$ for each scalar energy. For $A\ge tW$ take $F_1,F_2$, giving the two squares plus $WH(A/W)$. Else use $Y$ twice, giving the squares plus $Wh_Y$. The two fluxes coincide on the switch. A maximum of smooth functions is locally Lipschitz and the gradients agree almost everywhere on the tie set. The last estimate follows by splitting $F_1-Y=(1-t)E$ and doubling both square costs.

The key check before applying it is $h_Y=H(t)+(1-t^2)|E|^2-2\nabla t\cdot E$. The positive variance must pay for the moving threshold.

## Limits

I did not verify the paper’s long geometric positivity calculation that supplies these hypotheses, nor the global existence of the section. Bounding only $H(1)$ misses the second branch.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open. For direct and exchanged boundary amplitudes on a doubled gauge configuration space, try two integration-by-parts fields whose weighted fluxes agree at a likelihood threshold. Test the term involving the derivative of that threshold and the positivity of both remainders on a one-plaquette orbit. The sign failure of fixed pairing in the batch test motivates switching. Require an actual positive excess for the exchange observable, uniformly in cutoff, and check that it disappears for U(1).
