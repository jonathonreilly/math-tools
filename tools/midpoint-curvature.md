---
name: Half-holonomy formula for the Wilson Hessian
does: Cancels the indefinite curvature term in a lattice variation by transporting halfway around each face.
use_when: A charged vector depends on the configuration and one also controls a weighted derivative in configuration space.
kind: algebraic
field: Lattice gauge theory
status: proved
checked: Codex checked Lemmas 2–4 by expansion and the sign of the weighted Bochner term.
source: https://doi.org/10.5281/zenodo.25555603 §§2–3
found: 2027-01-01
---

## Statement

PROVED. Periodic $d$-cube of side $N\ge2$, $d\ge2$, positive links $U_i(x)$, tangent in the convention $\dot U=\xi U$ with $\xi$ imaginary quaternion. For each positive face in directions $i<j$ number its links along the boundary with signs $++--$. Set
\[
 W=U_1U_2U_3^{-1}U_4^{-1}=t+h,\quad
 (a,b,u,v)=(\xi_1,\operatorname{Ad}_{U_1}\xi_2,\operatorname{Ad}_{U_4}\xi_3,\xi_4).
\]
Split vectors parallel and perpendicular to $h$. For $h=0$ take everything parallel. Define $Py=y_\parallel+t y_\perp+h\times y_\perp$ and
$\delta_1=a-Pu,\ \delta_2=v-P^{-1}b,\ C=a+b-u-v$.
Let $D_i(x)=\xi_i(x)-\operatorname{Ad}_{U_i(x-\hat i)}^{-1}\xi_i(x-\hat i)$. Put
\[
\begin{aligned}
G&=\sum_{x,i}|D_i(x)|^2+\sum_p(|\delta_1|^2+|\delta_2|^2),\\
B&=\sum_p(1-t)\sum_{z\in(a,b,u,v)} |z_\perp|^2,\\
K&=\sum_x|\sum_i D_i(x)|^2+\sum_p\big(
 |(\delta_1-\delta_2)_\perp|^2+|(\delta_1-P\delta_2)_\perp|^2
 +(1+t)|C_\parallel|^2\big).
\end{aligned}
\]
For $H=\sum_p t$, $\operatorname{Hess} H(\xi,\xi)=G+B-K$. For smooth $\xi(U)$, Wilson density $\mu\propto e^{\beta H}$, $\beta>0$, consequently
\[
 E(G+B)+\beta^{-1}(\|d\xi\|^2+\|\delta_\mu\xi\|^2)
 = E K+\beta^{-1}(\|\nabla\xi\|^2+2\|\xi\|^2).
\]
Use the round unit metric, the exterior derivative of the dual one-form counting each pair once, its weighted codifferential and the product Levi-Civita derivative. Norms use $\mu$.

## Why it works

CHECKED. Cyclically order the velocity factors as $z=(-u,-v,a,b)$. The negative face Hessian is $t|C|^2+2\sum_{i<j}h\cdot(z_i\times z_j)$. Expanding the divergence square and shifting indices gives the diagonal sum in $G$ plus twice the face sum of $(a-u)\cdot(v-b)+(P^2u-u)\cdot b$. In the transverse terms of $K$ the mixed product $-2\delta_1\cdot(I+P)\delta_2$ contributes $-2P^2u\cdot b$, canceling the transported corner. The remaining products use $Py\cdot z=ty\cdot z+h\cdot(y\times z)$ transversely. The parallel part uses $C=\delta_1-\delta_2$ there. Weighted Bochner contributes $\operatorname{Ric}=2I$ and $-\beta\operatorname{Hess}H$.

## Limits

Changing the transport in $G$ to an ordinary one-link transport changes the identity. Neither $K$ nor $\|\nabla\xi\|^2$ comes with a small upper bound. The circle has zero Ricci term.

## Tried on

- Wilson slow scalar (2027-01-01), CHECKED. For an invariant gradient the gauge divergence and $d\xi$ are zero, but this still gives no small upper bound on $G$ from a small scalar eigenvalue.
