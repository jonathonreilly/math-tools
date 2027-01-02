---
name: Prescribing central translations by a relative cup product
does: Free all boundary translation parameters of a triangular representation by one nonzero parabolic class.
use_when: The corner entry has one additive compatibility condition left after each boundary action has been split separately.
kind: algebraic
field: Relative cohomology of Seifert pieces
status: proved
checked: Codex checked the sign of the central correction, the local conjugation and the vanishing case.
source: [Uniform linearity of graph manifold groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.pdf) · §3.1 pp. 5–6, Lemma 3.1, equations (3.1)–(3.4)
found: 2026-12-29
---

## Statement

PROVED. Use a Seifert group over a compact oriented genus $g$ orbifold of negative orbifold Euler characteristic with $b>0$ boundaries. The central fibre is $z$, cone lifts satisfy $x_j^{\alpha_j}=z^{a_j}$ with coprime data and $\alpha_j\ge2$, and the product of handle commutators followed by cone then boundary lifts $c_i$ equals $z^h$. Let $V$ be a finite-dimensional module of the quotient by $z$ in characteristic zero with matrices $B$. Drill the cones to form $S$. Put
$$P=\ker[H^1(S;V)\to H^1(\partial S;V)],\qquad T(k)=I+kE_{1,\dim V+2}.$$
If $P\ne0$, arbitrary scalars $k,r_i$ occur in one upper triangular block representation with diagonal $(1,B,1)$, $z\mapsto T(k)$ and, in a separate unitriangular basis per boundary, $c_i\mapsto\operatorname{diag}(1,B_{c_i},1)T(r_i)$. If $P=0$ such data require $\sum r_i=k(h-\sum a_j/\alpha_j)$.

## Why it works

PROVED. Choose column cocycle $a$ of nonzero parabolic class and a row cocycle $b'$ with boundary primitives pairing nontrivially by relative duality (CITED). On the free group of $S$ solve $\delta w(g,l)=-b'_gB_ga_l$. Use adjacent blocks $b'_gB_g,a_g$ and corner $w_g$. For each boundary generator $p_j$ write $a_p=(B_p-I)v_j$, $b'_p=\beta_jB_p^{-1}-\beta_j$ on its subgroup. Conjugation with upper adjacent blocks $\beta_j,v_j$ leaves translation $t_j=w_{p_j}+\beta_j a_{p_j}$. Its sum $\Delta$ is nonzero because the relative cup class is represented after correction by this boundary tuple, and restrictions of scalar classes have sum zero.

CHECKED. Prescribe $u_j=ka_j/\alpha_j$ at cones and $r_i$ elsewhere. Scale rows, row primitives and corners by $\lambda=(\sum u_j-kh)/\Delta$, then multiply each peripheral generator by $T(u_j-\lambda t_j)$. Cone powers and the total product are now exact. When $P=0$ one global conjugation removes the column, leaving an additive corner.

## Limits

Local bases need not coincide. Translation control alone does not give faithfulness. I did not verify the order-seven coefficient system or the dimension optimum.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. Relative cohomology frees an additive boundary datum without estimating its Boltzmann weight.
