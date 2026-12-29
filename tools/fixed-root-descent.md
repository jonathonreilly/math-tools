---
name: Descent along an affine root constraint
does: Reduce an inequality evaluated at a selected root to faces and recession directions without differentiating the root.
use_when: Two parameters enter affinely at fixed spectral parameter and a sign separates the desired branch.
kind: algebraic
field: Polynomial stability
status: proved
checked: CHECKED by Codex by following both orientations of the level line and checking the branch separation.
source: https://doi.org/10.5281/zenodo.25652666 §3.4–3.5, pp. 9–11 and Appendix C
found: 2026-12-26
---

## Statement

**PROVED** (two-parameter reduction). Let $D=\{(x,y)\ge0:L(x,y)\ge0\}$ with $L$ affine. For every $z\in D$ suppose $Q_z(u)$ is quadratic with simple roots $u_-<u_+$ and $R_z(u_-)<0<R_z(u_+)$. Suppose $Q_z(u)$ and $G_z(u)=R_z(u)-N_z$ are affine in $z$ at fixed $u$, and $R$ continuous in $z$. To prove $G_z(u_+(z))\ge0$ it suffices to prove it on $xyL=0$ and verify this ray condition at each interior $z$ with $u=u_+(z)$:
\[
d\ne0,\ d\ge0,\ D_d L\ge0,\ D_d Q_z(u)=0
\quad\Rightarrow\quad D_d G_z(u)\ge0 .
\]
All derivatives here hold $u$ fixed. On a bounded polygon one can instead use all its edges and omit the ray check.

## Why it works

**CHECKED.** Choose a nonzero direction killing the scalar slope of $Q$ and orient it to make $G$ nonincreasing. If flat, choose an orientation with a negative coordinate. The fixed root cannot switch branches along a feasible segment since the sign of $R$ would pass through zero. A first boundary hit therefore gives a lower bound back at the starting point. An infinite decreasing ray contradicts the ray hypothesis.

**PROVED** in the paper's application, $Q=c_1u^2-c_3u+P_5$, $R=P_6-c_4u+c_2u^2-u^3$, $N=N_6$, $L=P_6-6N_6$. Interlacing distinguishes the roots. Leading coefficients certify the rays and paired parameter eliminations leave lower-dimensional faces.

## Limits

A path where the reference polynomial ceases to be stable needs a new branch argument. A nonnegative leading term of an unrelated polynomial gives no ray bound. I did not replay the 34-face recursion or coefficient certificates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. Try reducing a two-parameter polynomial enclosure of a transfer eigenvalue. Reject if one coefficient contains an uncancelled product of the parameters or the selected root collides on a face. This would simplify a certificate without supplying scale control.
