---
name: Imposing an involution with high-degree relators
does: Use a filtered Frattini complement to impose all sign identifications with half the generator count.
use_when: Paired generators carry cyclic translation symmetries and a weighted infinitude test has little margin.
kind: algebraic
field: Profinite group theory
status: proved
checked: Codex checked the cyclic endpoint argument, graded complement and relation costs by hand. Lean checked the strict numerical margin.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-surface-counterexample-to-Shafarevich-holomorphic-convexity-September-23-2026/paper.pdf) §4, shift basis and involution presentation, and §5, deep action and infinitude [TeX lines 14–275](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-surface-counterexample-to-Shafarevich-holomorphic-convexity-September-23-2026/build/sections/04-involution.tex#L14-L275)
found: 2026-12-22
---

## Statement

PROVED. Let $L$ be free pro-2 on $a_{h,j}$, $h\in(\mathbb Z/4)^2,\ j=0,1,2$. Let $T_1,T_2$ shift the two coordinates and $\sigma a_{h,j}=a_{b_j-h,j}^{-1}$, where each $b_j$ is nonzero modulo two. Put $\delta_T x=T(x)x^{-1}$. The $u_{il,j}=\delta_{T_1}^i\delta_{T_2}^l a_{0,j}$, $0\le i,l<4$, form a free basis. Give $u_{il,j}-1$ degree $1+i+l$ in the completed noncommutative Magnus algebra over $\mathbb F_2$. Let $\nu(g)$ be the minimum weighted degree in $g-1$.

One can choose 24 elements $g$ of assigned weights $w_g\le\nu(g)$ such that the closed normal closure of $\sigma(g)g^{-1}$ imposes the entire involution, and every such relator has degree at least $w_g+1$. Their weight polynomial and that of the basis are
$$
 G(t)=\sum_g t^{w_g}=3t(1+t)(1+t^2)^2,\qquad P(t)=(1+t)G(t).
$$

## Why it works

PROVED. In each Frattini block the differences give the monomial basis of $\mathbb F_2[\xi,\eta]/(\xi^4,\eta^4)$, where shifts multiply by $1+\xi,1+\eta$. For the full nonlinear degree bound, take $w_i=\delta_T^i w_0$ of degree at least $d+i$ through $i=3$. On formal generators of those weights substitute $S z_i=z_{i+1}z_i$ for $i<3$, fixing $z_3$. Then $S^4-I=(S-I)^4$ raises degree by four. The only occurrence of $z_3$ in $S^3 z_0$ is first. Evaluating at $w_i$, the true fourth iterate inserts $w_4$ in front and equals $w_0$. Hence $\nu(w_4)\ge d+4$. This closes the first shift. For the second use $T_2z=vz\Rightarrow T_2\delta_{T_1}z=T_1(v)(\delta_{T_1}z)v^{-1}$. For sign use $\sigma T=T^{-1}\sigma$ and $T^{-1}-T=T^{-1}(I-T^2)$, which raises by two. Conjugation errors have degree at least the sum of the two degrees. Thus each shift and sign differs from identity by at least one degree.

CHECKED. Set $u=\bar b_1\xi+\bar b_2\eta$ in each block and complete by a linear $v$. The degree-one part of $\sigma-I$ is $d=u+u^2\partial_u+v^2\partial_v$, from expanding shift inversion to second order. For $C$ spanned by $u^a v^b$ with $a=0,2$ and $0\le b<4$, projection of $dC$ onto odd $u$ is multiplication by $u$, an isomorphism. Lift the eight monomials per block as products of the corresponding original difference generators after expansion. Their vectors and relator vectors form a filtered basis. The Frattini criterion (CITED) gives generation by $g,\sigma g$. The involution inverts each relator so it descends and fixes the resulting generators.

## Limits

Cost at $0<t<1$ is at most $tG(t)$, leaving $1-G(t)$ before additional relations. At $t=49/200$, $4t<1$ and $G(t)>257/250$. The source counts at most $97\cdot4^N$ further relators of degree $\ge N+1$ at each depth $N\ge J$, costing $\le97t(4t)^J/(1-4t)$. Choose $J$ before fixing large powers of the finitely many remaining meridians. Infinitude uses weighted Golod–Shafarevich (CITED). I did not check the geometric monodromy-to-filtration transfer. A zero shift modulo two spoils this complement.

CHECKED. The Lean kernel verified the strict inequalities after clearing the denominator at $49/200$ in [Exchange.margin](../work/openai/b12/Exchange.lean), with axiom report. The group theory and the tail bound are hand arguments.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Pro-2 degree is not suppression by the Wilson measure. First try a high-degree word on flat holonomies before assigning any decay.
- Burnside-type constructions with symmetry — ARGUED, untested for extra prescribed identities. Check total weighted cost before adding them.
