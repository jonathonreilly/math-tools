---
name: A pure-trace correction of arbitrary final height
does: Preserve a dominant energy inequality while choosing the final boundary forcing after all geometric estimates.
use_when: A regular level is available but its mean curvature is finite with no useful uniform upper bound.
kind: construction
field: Geometric PDE
status: proved
checked: Codex checked the dimension-three margin and obtained the sharp scalar width test by integrating the differential inequality.
source: OpenAI math [260.02 §6, freely chosen late plateau](https://github.com/openai/math/blob/25d68c071b/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026/paper.pdf) and [260.01 §8, neutral exterior in prepared numerical comparison](https://github.com/openai/math/blob/25d68c071b/preprints/The-spacetime-Penrose-inequality-with-charge-and-original-data-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Here is the local version. Let $n=k+1\ge3$, $\gamma=e^{2(z+y)}\bar g$ with smooth functions, $y\ge y_0$, and work on $|h|\le b_3$, $b_3>0$. Assume $R_\gamma\ge0$ throughout. On $b_3/4\le|h|\le b_3$ require
\[
 e^{2(z+y)}R_\gamma/2\ge c_*+A|dz|_{\bar g}^2+
 \mathbf1_{y\ge0} B|dy|_{\bar g}^2,\qquad |dh|_{\bar g}\le\epsilon ,
\]
where $c_*,A,B>0$ and $d=nk/2-(k^2/4)(1/A+1/B)>0$. Choose smooth $\beta=0$ for $y\le0$, $0\le\beta'\le1$, $\beta'=1$ eventually, and $0<C_-\le e^{y-\beta(y)}\le C_+$ for $y\ge y_0$. Choose a smooth cutoff $0\le\chi\le1$ from zero to one between $b_3/4$ and $b_3/2$. If
\[
 \epsilon(\pi/2)\|\chi'\|_\infty\le\min\{c_* /(kC_+),dC_-/k\},
\]
then for **every** finite $M\ge0$, set $H=\tan((\arctan M)\chi(|h|))$, $a=e^{-z-\beta(y)}H$, $K=-a\gamma$. The neutral constraint is satisfied,
$R_\gamma/2+nk a^2/2\ge k|da|_\gamma$.
On any compact smooth level inside the constant upper band, $M$ can now make the chosen mean curvature plus tangential trace of $K$ strictly negative.

## Why it works

**CHECKED** On multiplying by $e^{2(z+y)}$, the derivative of the prefactor costs at most $(nk/2-d)e^{2(y-\beta)}H^2$ after spending the two gradients by Young's inequality. The second gradient is spent only where available. The remaining derivative costs at most $k e^{y-\beta}\epsilon(\pi/2)\|\chi'\|_\infty(1+H^2)$. The residual constant and quadratic margin pay it. In dimension three $A=2/3,B=1$ leave $d=1/2$. For $k\ge3$, $A=(k^2-1)/8,\ B=k(k-1)/2$ leave at least 3.

## Limits

**CHECKED** A scalar transition $0\to M$ on width $w$ with $|H'|\le C(1+H^2)$ requires $Cw\ge\arctan M$. Linear growth instead would require width growing at least logarithmically in $M$. Smoothness at $h=0$ follows from the lower plateau. There is no claim for infinite $M$. I did not check the estimates producing the band.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — A possible way to truncate an unbounded boundary test uniformly if a genuine positive quadratic reserve pays its derivative. Try a single link at a zero of the proposed reserve. A derivative that only admits a linear bound fails the width test. Untested.
- **ARGUED** Penrose bounds with singular enclosures (2026-12-28) — Worked for selecting a smooth regular level after the scalar solves, with no bound on its curvature across the sequence.
