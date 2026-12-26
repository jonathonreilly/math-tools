---
name: Normalization and obstruction from the first shell slope
does: Determines two origin values exactly and detects impossible curvature data from contacts alone.
use_when: A sharp lattice Fourier bound leaves one slope free at the exclusion radius.
kind: rigidity
field: Geometry of numbers
status: proved
checked: CHECKED by Codex · the scaled Poisson identity and both derivatives in arbitrary dimension.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf §5, exact origin value, final dilation and second differentiated identity
found: 2026-12-22
---

## Statement

**PROVED** in the plane. **CHECKED** in the following form. Let $\Lambda$ be a unit-covolume lattice in $\mathbb R^d$ isometric to its dual. Use Fourier phase $-2\pi i x\cdot\xi$. Let a radial real Schwartz pair have smooth profiles $G_1,G_2$ in $s=b|x|^2$, $b>0$ chosen so the shortest nonzero shell has $s=1$. Write $r(s)$ for shell multiplicity and $M=r(1)$. Suppose both profiles vanish on every positive shell and both first derivatives vanish there except $G_1'(1)=-a$. Then with $p=d/2$,
$$G_1(0)=G_2(0)=Ma/p,\qquad
\sum_{s>0}r(s)s^2(G_1''(s)-G_2''(s))=p(p+1)G_2(0).$$
If $G_1\le0$ for $s\ge1$ and $G_2\ge0$ for $s\ge0$, necessarily $G_1''(1)-G_2''(1)\ge(p+1)a$.

## Why it works

**CHECKED.** Apply Poisson summation to $F(\sqrt t\,x)$ to equate $\sum r(s)G_1(ts)$ and $t^{-p}\sum r(s)G_2(s/t)$ including the origin. Differentiate at one, justified by uniform Schwartz decay for $t$ near one. The first derivative leaves $-Ma=-pG_2(0)$. The second derivative on the right contributes $p(p+1)G_2+2(p+1)sG_2'+s^2G_2''$. Higher shells have nonpositive curvature difference by the signs. For the triangle $M=6$, $b=\sqrt3/2$. With $a=Q_1 e^{-\pi h}>0$ this gives the positive origin without any enclosure of that value. Replacing $F$ by $F(x/\sqrt b)/(bF(0))$ gives origins $1/b,1$ in the plane.

## Limits

**ARGUED.** Necessary conditions only. A second nonzero slope or unsatisfied artificial contact changes the calculation if on a true shell. Off-shell nodes carry no Poisson weight. I did not independently build the required pair.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No matching self-dual shell identity in the Wilson problem.
- ARGUED (2026-12-22) · Untested. Other conjecturally sharp Fourier packing bounds. Reject trial normalized profiles whose boundary slope or curvature violates the two identities.
