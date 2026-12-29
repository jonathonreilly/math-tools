---
name: Masking overlapping jumps in the value variable
does: Local compression of cluster intervals gives null projected traces despite countably many mismatched disks.
use_when: Singularities have disjoint cores and square-summable spatial radii and oscillations, while total oscillation may diverge.
kind: rigidity
field: Geometric function theory
status: proved
checked: CHECKED by Codex for the overlap cost, tail recovery and final deficit
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Removable-Boundaries-and-Rigidity-of-Circle-Domains-September-23-2026/build/sections/traces.tex#L11-L343 (§ on common point traces) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Removable-Boundaries-and-Rigidity-of-Circle-Domains-September-23-2026/build/sections/sobolev.tex#L196-L330 (§ on extending across removable dust) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Removable-Boundaries-and-Rigidity-of-Circle-Domains-September-23-2026/build/sections/rigidity.tex#L84-L193 (§ on length and area)
found: 2026-12-26
---

## Statement

**PROVED.** Let $\Omega,\Omega'$ be domains in the sphere containing infinity, each complementary component a singleton or closed round disk. Let $f:\Omega\to\Omega'$ be a conformal equivalence fixing infinity. Suppose every sphere homeomorphism conformal off $\partial\Omega$ is Möbius. Let $C$ consist of point components with a point as the corresponding target end, denoted by $f_*(x)$. For $e=1,i$ and a.e. line $\ell$ parallel to $e$, the orthogonal projection $\pi_e f_*(C\cap\ell)$ has length zero. This is the trace input to rigidity.

## Why it works

**PROVED.** Index all other end pairs by $j$, with radii $r_j,s_j\ge0$ and projected target centers $\beta_j$. Use the scalar $b=\pi_e f$ with a cutoff equal to one near the holes and zero near infinity, extended by centers or common traces. Enlarge $[\beta_j-s_j,\beta_j+s_j]$ at each end by positive square-summable margins to open intervals $I_j$ of lengths $l_j$. Both radii lists are square summable by area.

At integer $m\ge1$, use concentric source balls $B_j$ of radii $d_j=(1+1/m)r_j$ when $r_j>0$, and $d_j=2^{-j}/m$ otherwise. Use cutoffs $\lambda_j\in[0,1]$ zero near the component, one outside its ball, with Lipschitz constant $2(m+1)/d_j$. For $A$ containing the ranges in $(-A,A)$, set
$$
 F_m(x,t)=\int_{-A}^t\inf_{j:s\in I_j}\lambda_j(x)\,ds,\qquad U_m(x)=F_m(x,b(x)),
$$
using one for an empty infimum. At a given component, all sufficiently late interfering intervals lie inside its already suppressed interval by upper semicontinuity of ends. Near a common point, the late intervals lie in one arbitrarily short interval. Their **union** controls the effect on the primitive, giving continuity.

**CHECKED.** Finite minima give a fixed-endpoint spatial variation density $P_m=2(m+1)\sum l_j1_{B_j}/d_j$. Within each of the positive and zero radius lists one has disjoint subsets $E_j\subset B_j$ of area $\gtrsim d_j^2$. Use the original interiors in the first, subtract all later balls in the second (area loss at most a third). Against a nonnegative $g$, the $j$th summand without the prefactor costs at most $C l_j\|Mg\|_{L^2(E_j)}$ by the maximal average over the ball. Thus $P_m\in L^2$ by the **CITED** maximal theorem. No sum of the $l_j$ is needed.

**PROVED.** This controls gradients off the remaining compact removable dust. The paper's continuous Sobolev extension theorem gives global $W^{1,2}$, hence absolute continuity on typical lines for all $m$. It obtains extension by retaining low-energy contour barriers. A nontrivial limiting end would charge at least $|J|/(2L)$ energy on parallel lines over a fixed projection interval $J$ inside a box of width $2L$, contradicting arbitrarily small retained energies.

**CHECKED.** On a typical line the intervals for balls meeting it at $m=1$ have summable lengths, by integrating to get $2\sum d_{j,1}l_j<\infty$. Call the tail union after $N$ such indices $T_N$ and take $H_N' = 1_{\mathbb R\setminus T_N}$ by integration. Locally at each common point take $m$ large enough to miss the first $N$ balls. Comparing endpoints at fixed location first gives
$$
 |H_N(b(x))-H_N(b(y))|\le\int_{[x,y]}(|U_m'|+P_m)
$$
on nearby common points of the line. These points form a length-null set by source removability and slicing. Their compressed image is null by interval covers. The one-dimensional area formula recovers nullity off $T_N$, even on a set where $H_N$ is many-to-one. Let $N$ increase.

## Limits

The bound grows with $m$. Countably many systems suffice. I have not established extension independently. The final flux argument needs geometry too. After normalizing $f=z+O(1/z)$, the paper bounds the tail error by $16\sum_{j>N}r_js_j$. The limiting lower bound on $2\int|f'|+2\pi\sum r_js_j$ is $2\pi R^2$ in a large disk. **CHECKED.** A slack $\epsilon$ here would yield $\int(|f'|-1)^2+\pi\sum(r_j-s_j)^2\le\epsilon$ by adding source and image area bounds. The target dust needs no area assumption.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Uniform control of an exceptional set of boundary values would need a weighted replacement for line slicing and the disjoint planar areas. The mask alone loses control with the number of resolved scales.
