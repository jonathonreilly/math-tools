---
name: Directional gain by measuring one column
does: Control the transverse Hilbert–Schmidt defect of a chosen column by the increase in its mean length under conditioning.
use_when: The test vector is fixed and controlling all matrix entries through trace distance would cost dimension.
kind: bound
field: Quantum information
status: proved
checked: Codex checked the sign expansion, fourth moments, interpolation and geometric loss
source: https://hexagonmath.org/2612.05888v1 §2.2, directional gain lemma
found: 2026-12-22
---

## Statement

PROVED. Let $\omega$ be a state on a separable complex Hilbert tensor product $A\otimes B$, $\sigma=\mathrm{Tr}_B\omega$, $v$ a unit vector in $A$, $a=\|\sigma v\|>0$, $P=1-uu^*$ with $u=\sigma v/a$. A finite measurement of $B$ with probabilities $p_y$ and conditional states $\sigma_y$ on $A$ gives
\[
 D^2=\|(P\otimes I)\omega(|v\rangle\otimes I)\|_{HS}^2
 \le648\, G(a+G),\qquad G=\sum_y p_y\|\sigma_yv\|-a .
\]
If $a=0$, positivity gives a zero column. The proof does not need slot symmetry for this step.

## Why it works

CHECKED. Use blocks $d_{ij}=P\omega_{ij}v$ in a basis of $B$. Choose a finite square of size $k$ containing half the squared norm. Try two measurements. First record random signs and use the two effects $(I\pm\mathrm{diag}(\epsilon_i))/2$ with diagonal extended by zeros. Second use $4^{-k}zz^*$ for all independent fourth roots and include the complement. The mean projected length dominates respectively the mean norm of $\sum\epsilon_i d_{ii}$ or $\sum\bar z_i z_j d_{ij}$. Ordered off-diagonal characters are orthogonal, so the better second moment is at least $D^2/4$. Each fourth root is two independent signs combined as $(\epsilon+i\epsilon')/(1+i)$. The degree-two sign bound $\|Y\|_4^2\le9\|Y\|_2^2$ follows by splitting the last sign and iterating $\|A+\epsilon B\|_4^2\le\|A\|_4^2+3\|B\|_4^2$, summing over real coordinates. Interpolation gives mean norm at least $D/18$.

Finally $\|Px\|^2\le2\|x\|(\|x\|-\Re\langle u,x\rangle)$. Average its square-root bound by Cauchy–Schwarz and use $\sum p_y\sigma_y=\sigma$.

## Limits

The measurement depends on the state and direction. The estimate is blind to a decoupled sector perpendicular to $v$. I did not check the optical incidence certificate or copy-complexity bounds.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Failed as a one-vector purity certificate. A product extension of $\sigma=\mathrm{diag}(1/2,1/2)$ has zero transverse defect for a basis vector but purity $1/2$. To use the gain on transfer states one needs a simultaneous estimate and a bound on the omitted trace.
