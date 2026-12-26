---
name: Removing divisors by a drop in numerical dimension
does: Turn bigness after adding a boundary into bigness after a large nef twist.
use_when: All unwanted divisors have strictly lower numerical dimension for the same nef class.
kind: bound
field: Algebraic geometry
status: proved
checked: Codex checked the simultaneous injection bound and a sharp failure without strict drop.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Orbifold-and-logarithmic-Iitaka-subadditivity-September-26-2026/paper.pdf) §5, final section count [TeX lines 815–902](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Orbifold-and-logarithmic-Iitaka-subadditivity-September-26-2026/build/sections/period-positivity.tex#L815-L902) | [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Hodge-lines-and-ordinary-Iitaka-subadditivity-September-27-2026/paper.pdf) §5, section estimates [TeX lines 9–71](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Hodge-lines-and-ordinary-Iitaka-subadditivity-September-27-2026/build/sections/05-quotient.tex#L9-L71)
found: 2026-12-22
---

## Statement

PROVED. On a smooth complex projective variety $Z$ of dimension $n$, let $J$ be nef, $A$ arbitrary, both rational divisors, and $D=\sum d_i E_i$ effective rational with distinct smooth prime components and $d_i>0$. For nef $L$ on an $m$-fold write $\nu(L)=\max\{k:L^k H^{m-k}>0\}$ with $H$ ample. If $A+D$ is big and $\nu(J|_{E_i})<r=\nu(J)$ for each $i$, then $A+tJ$ is big for all sufficiently large rational $t$.

## Why it works

PROVED. Pick rational ample $H_1$ with $A+D-H_1$ rationally effective. In degree $m$ clear denominators and subtract $mD$ one component at a time. Each of $md_i$ restrictions on $E_i$ costs at most $h^0(E_i,m(H_2+tJ)|_{E_i})$ for a **single** ample $H_2$.

CHECKED. Choose ample integral $B_0,B_i$ making a fixed multiple of $B_0-A-D$, and each $B_i,B_i+E_i$, globally generated. Take $H_2=B_0+\sum d_i B_i$. After $k_i$ removals the difference to the majorant is
$$
 m(B_0-A-D)+\sum_i[(md_i-k_i)B_i+k_i(B_i+E_i)].
$$
A section nonzero generically on the component gives the injection. Fix $t$ first. Divide by $m^n/n!$ and apply asymptotic Riemann–Roch (CITED) to the ample comparisons. The volume lower bound
$$
 (H_1+tJ)^n-n\sum_i d_i (H_2+tJ)^{n-1}E_i
$$
has positive degree-$r$ leading term and losses of degree at most $r-1$. For $r=0$ the boundary must be empty.

## Limits

CHECKED. On $\mathbf P^1\times\mathbf P^1$ take $J=(1,0), A=(1,-1), D$ twice a prime of class $(0,1)$. The restriction has rank one. The sum is ample but no positive twist removes the negative second degree. No estimate here verifies the Hodge-theoretic rank drop.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A seam of dimension three can still cost a diverging power of the cutoff in an absolute pressure difference.
- Generalized abundance — ARGUED, untested for nef moduli terms on period quotients. First check each boundary restriction separately.
