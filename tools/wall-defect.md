---
name: Transporting a defect through splitting walls
does: Converts a defect bound proportional to slack at a single positive volume to an exact inequality beyond an explicit threshold.
use_when: A strict violation persists along smooth arcs but the object realizing it can split at walls.
kind: comparison
field: Tilt stability on threefolds
status: proved
checked: Codex differentiated the branch, derived the three barriers and checked superadditivity and the proportionality exception.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §4, finite filtrations and semicircle, §7, transport and quadratic inequality, §8 for limits
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth projective complex threefold take integral ample $H$, rational numerical $B_0$, real $b$, $B=B_0+bH$, $h=H^3$. Use
\[
 (r,d,w,z)=(\operatorname{ch}_0,H^2\operatorname{ch}_1^B/h,
 H\operatorname{ch}_2^B/h,\operatorname{ch}_3^B/h),\quad \operatorname{ch}^B=e^{-B}\operatorname{ch}.
\]
Tilt coherent sheaves at slope $d/r=0$, keeping positive factors and torsion and shifting nonpositive torsion-free factors by $[1]$. In this heart compare each nonzero proper subobject with its quotient by $\nu=(w-a^2r/2)/d$, $a>0$, infinity at $d=0$. Semistability means $\le$, stability means $<$.

For finite-slope semistables of slope zero put
\[
 \Delta=d^2-2rw,\quad S=\Delta/d,\quad D=z-a^2d/6 .
\]
If at some $A>0$ for **every** $b$ and such object $D\le CS$ with $C\ge0$, then for all $a,b$ at slope zero
\[
 D\le\max(C+A^2/6,CR_0/A)d,\qquad
 D\le0\text{ for }a>R_0=A+3C/A.
\]
The [fixed-volume bound](frobenius-defect.md) gives the premise after changing to a very ample multiple and translating the origin of $b$. A bare bound $Cd$ there would not suffice when $d=A|r|$.

## Why it works

**CHECKED.** Along a fixed zero-slope class $\Delta$ is twist invariant, $d=\sqrt{\Delta+a^2r^2}$ and $b'=-ar/d$. This also gives $b'=0$ for rank zero. With $\partial_b z=-w$ obtain
\[
 (D-kS)'=S(-a/3-k'+kar^2/d^2),\qquad ar^2/d^2\le1/a.
\]
Use $k=C+(A^2-a^2)/6$ moving up to $A$ (derivative nonnegative), $k=Ca/A$ moving down (nonpositive), and $k=a(R-a)/3$ moving down from $R>R_0$ (nonpositive, $k(R)=0,\ k(A)>C$). Thus a strict violation survives. On splitting, $D$ adds and $S\ge\sum S_i$ by weighted Cauchy–Schwarz, so one factor still violates the barrier.

**PROVED.** A zero-dimensional initial subobject of a quotient in an equal-slope split must first be pulled back into the subobject. Finite denominators are bounded below using the rank estimate and integrality. At a genuine wall $\Delta-\sum\Delta_i=2\sum_{i<j}(d_i d_j-a^2r_i r_j)>0$. Equality would force proportional triples with same rank sign and $d_i=a|r_i|$. Their stability and equal slopes persist back across the wall, contradicting prior stability of the extension. Rational $B_0$ makes nonnegative $\Delta$ discrete, so replacement terminates.

**CHECKED.** For any finite slope $u$, move to $(\sqrt{a^2+u^2},b+u)$. The numerical slope becomes zero and the volume cannot decrease. The paper proves semistability along the arc by open and closed continuation of finite stable filtrations. Expanding gives $a^2\Delta/2+2w^2-3dz=-3dD_{\rm new}$, hence nonnegativity for $a>R_0$.

## Limits

**CITED.** Tilt discriminant positivity, openness and continuity of phases are inputs. I did not verify their proofs. The threshold is real. For a smooth integral divisor $i:Y\hookrightarrow X$ with $H|_Y=-Y|_Y$, §8 gives $z/d=1/24-\delta/2$ for slope-zero semistable pushforwards of torsion-free positive-rank sheaves. Here $\delta=\mu^2-2\operatorname{ch}_2^{B_0|_Y}/(\operatorname{rk}\,H^2Y)$ with normalized twisted surface slope $\mu$. The rank-one untwisted structure sheaf has $\delta=0$, giving a violation below $1/2$ whenever semistable. Higher thickenings have destabilizing layers.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A continuation argument from strong coupling would need a superadditive nonnegative slack, a signed derivative and a well-founded quantity at changes of branch. The pressure derivative is a difference of extensive plaquette sums with no such sign established. A proposed scalar barrier valid unchanged for U(1) fails the test.
