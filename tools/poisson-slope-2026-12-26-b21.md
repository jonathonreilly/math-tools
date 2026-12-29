---
name: Normalization and obstruction from the first shell slope
does: Determines both origin values from shell slopes, including nonzero energy contacts and equilibrium.
use_when: A Fourier bound needs exact normalization despite approximate numerical data at the origin.
kind: rigidity
field: Geometry of numbers
status: proved
checked: CHECKED by Codex for the scaled identity, differentiation at equilibrium and signs. Earlier shell calculation cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf §5, exact origin value, final dilation and second differentiated identity | https://doi.org/10.5281/zenodo.25652216 §7.7, Proposition 7.21 and Theorem 7.1, pp. 50–51
found: 2026-12-26
---

## Statement

**CITED · previously PROVED** in the plane. **CITED · previously CHECKED** in the following form. Let $\Lambda$ be a unit-covolume lattice in $\mathbb R^d$ isometric to its dual. Use Fourier phase $-2\pi i x\cdot\xi$. Let a radial real Schwartz pair have smooth profiles $G_1,G_2$ in $s=b|x|^2$, $b>0$ chosen so the shortest nonzero shell has $s=1$. Write $r(s)$ for shell multiplicity and $M=r(1)$. Suppose both profiles vanish on every positive shell and both first derivatives vanish there except $G_1'(1)=-a$. Then with $p=d/2$,
$$G_1(0)=G_2(0)=Ma/p,\qquad
\sum_{s>0}r(s)s^2(G_1''(s)-G_2''(s))=p(p+1)G_2(0).$$
If $G_1\le0$ for $s\ge1$ and $G_2\ge0$ for $s\ge0$, necessarily $G_1''(1)-G_2''(1)\ge(p+1)a$.

**PROVED for planar Lennard–Jones. CHECKED general version.** Let $\Lambda$ have covolume one in $\mathbb R^d$, with no self-duality requirement. Let $F,\widehat F$ be a real continuous radial Fourier pair, with $F,\widehat F\in L^1$. Assume Poisson summation and locally uniform absolute convergence of both scaled lattice sums and their first derivatives for $t$ near one, using length factors $\sqrt t$ and $1/\sqrt t$. On every nonzero lattice vector require value and dilation derivative of $F$ to agree with those of $V$. On every nonzero dual vector require both for $\widehat F$ to vanish. Put $E(t)=\tfrac12\sum_{p\in\Lambda\setminus\{0\}} V(\sqrt t\,p)$ and assume termwise differentiation here too. Then
$$\widehat F(0)=-4E'(1)/d,\qquad F(0)=\widehat F(0)-2E(1).$$
At equilibrium $E'(1)=0$, if $F\le V$ away from zero and $\widehat F\ge0$, every $N$ distinct points have unordered pair energy at least $N E(1)$.

## Why it works

**CITED · previously CHECKED.** Apply Poisson summation to $F(\sqrt t\,x)$ to equate $\sum r(s)G_1(ts)$ and $t^{-p}\sum r(s)G_2(s/t)$ including the origin. Differentiate at one, justified by uniform Schwartz decay for $t$ near one. The first derivative leaves $-Ma=-pG_2(0)$. The second derivative on the right contributes $p(p+1)G_2+2(p+1)sG_2'+s^2G_2''$. Higher shells have nonpositive curvature difference by the signs. For the triangle $M=6$, $b=\sqrt3/2$. With $a=Q_1 e^{-\pi h}>0$ this gives the positive origin without any enclosure of that value. Replacing $F$ by $F(x/\sqrt b)/(bF(0))$ gives origins $1/b,1$ in the plane.

**CHECKED.** The left side of Poisson at $t=1$ has derivative $2E'(1)$. On the right only the derivative of the factor $t^{-d/2}$ applied to the origin survives. Evaluate the identity itself once to get $F(0)$. Fourier inversion gives $\sum_{i,j}F(x_i-x_j)=\int\widehat F(\xi)|\sum_j e^{2\pi i x_j\cdot\xi}|^2\,d\xi\ge0$. Remove the $N$ diagonal terms and divide by two. In the planar application the primal decay, also after dilation differentiation, is $O(|x|^{-6})$ and dual tails are Gaussian.

## Limits

**ARGUED.** Necessary conditions only. A second nonzero slope or unsatisfied artificial contact changes the calculation if on a true shell. Off-shell nodes carry no Poisson weight. I did not independently build the required pair.

**ARGUED.** Shell matching does not imply either global sign. A proof can use the origin identity before certifying positivity near zero, since its derivation needs no positivity. The interpolation and sign tables were not replayed.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No matching self-dual shell identity in the Wilson problem.
- ARGUED (2026-12-22) · Untested. Other conjecturally sharp Fourier packing bounds. Reject trial normalized profiles whose boundary slope or curvature violates the two identities.
- Yang–Mills (2026-12-26) · ARGUED. No direct application. To transfer the normalization step one needs a scale identity and vanishing derivatives for every unwanted mode. Stationarity of a variational ansatz alone does not supply this.
