---
name: A shift of independent central involutions
does: Gives one finitely presented complex algebra with a fixed projection and automorphism realizing every finite extinction time.
use_when: A repeated selection must use fixed relations while the test representation varies.
kind: counterexample
field: Group theory and homological algebra
status: proved
checked: Codex · Checked the commutator transfer, finite quotient independence including even periods, and first zero iterate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-algebra-of-infinite-little-finitistic-dimension-September-23-2026/paper.pdf §2, finite presentation, central shift and finite quotients
found: 2026-12-27
---

## Statement

PROVED · There is a finitely presented unital complex algebra $R$, central idempotent $e$ and automorphism $\alpha$ such that for each $m\ge1$ a finite-dimensional left module $Y_m$ has $H^jY_m\ne0$ for $0\le j<m$ and $H^mY_m=0$, where $H(Y)$ is $eY$ with action precomposed by $\alpha$.

Use the group algebra with commuting $T_1,T_2,T_3$ and symbols $U_i(a),V_i(a),W_{ij}(a)$ for integer $a$, indices in $\{1,2,3\}$, $i\ne j$ for $W$. Conjugation by $T_l$ adds the $l$th coordinate of weights $-e_i,e_i,e_i-e_j$ respectively to the argument. Impose $U_i(a)^2=1$. At different indices the $U,U$ and $V,V$ and $U,V$ pairs commute. $W_{ij}$ commutes with $U_h$ for $h\ne i$ and $V_h$ for $h\ne j$. At arbitrary indices of the integer arguments impose
\[
 [U_i(a),W_{ij}(b)]=U_j(a+b),\qquad
 [W_{ij}(b),V_j(c)]=V_i(b+c)
\]
using $[x,y]=xyx^{-1}y^{-1}$. Shift every $U$ argument by one for $\alpha$ and put $e=(1+[U_1(0),V_1(0)])/2$.

## Why it works

Retain argument-zero generators and relations, and make each generator commute with a basis of the kernel of its weight in $\mathbb Z^3$. Each required pair of weights has a unit two-row minor, so simultaneous conjugation recovers all arguments. Reordering $U_i(a)W_{ij}(b)V_j(c)$ both ways gives
$[U_i(a),V_i(b+c)]=[U_j(a+b),V_j(c)]$. Thus only the total $N$ matters. The spare index proves centrality of this $z_N$, and $U_i^2=1$ implies $z_N^2=1$.

CHECKED · In $5\times5$ matrices indexed $0,\ldots,4$ over $\mathbb F_2[t]/(t^m-1)$ take the three types to be identity plus $t^a$ times $E_{0i},E_{i4},E_{ij}$. Use diagonal $t$ in position $l$ for $T_l$, ones elsewhere. Matrix units give the relations and $z_N=1+t^NE_{04}$. The first $m$ powers of $t$ are a basis even for a nonreduced ring. In the regular complex representation of the finite image take the common character space with signs $+1$ through $m-2$ and $-1$ at $m-1$. The character projector has positive identity coefficient. At step $j+1$ the selector is $(1+z_j)/2$, as required.

## Limits

The group algebra need not be finite dimensional. The finite quotient need not carry the shift. The order of choices is the point. No assertion about a bound at fixed module dimension follows.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, a warning about uniformity. Every member of a family may eventually lose a sector with no common time. This example cannot itself be a positive self-adjoint time transfer with delayed exact extinction, since the kernels of all positive powers coincide.
