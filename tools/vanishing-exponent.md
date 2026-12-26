---
name: Strict improvement of a fixed jet at small exponents
does: Convert a weighted correction estimate into a uniform first-order gain for a constrained minimum of a small power integral.
use_when: Competitors preserve a leading coefficient but the objective exponent tends to zero.
kind: bound
field: Complex analysis and birational geometry
status: proved
checked: Codex derived an explicit bound by two concavity inequalities and checked the transverse order threshold.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Kodaira-dimension-and-whole-fiber-variation-September-26-2026/paper.pdf) §4, estimates for constancy, leading section and final small exponent gain [TeX lines 284–604](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Kodaira-dimension-and-whole-fiber-variation-September-26-2026/build/sections/04-constancy-estimates.tex#L284-L604)
found: 2026-12-22
---

## Statement

PROVED (small-exponent gain in the jet argument). CHECKED precise variant with explicit constants. Let $U$ minimize $\int|U|^p\,d\mu=1$ among feasible functions or sections in a fixed pointwise norm on a measure space. Let $V$ be feasible and vanish a.e. on $\{U=0\}$. Write $dP=|U|^p d\mu$, $R=|V|/|U|$ there where $U\ne0$. Suppose $R\le1+q$ for $q\ge0$ and $R\le a<1$ on a set of $P$-mass at least $s>0$, $0\le a<1$. For $0<p\le\eta\le1$,
$$
 E_P q^\eta\ \ge\ (\eta/p)s(1-a^p)\ \ge\ s(1-a^\eta).
$$
CHECKED sharpening. The explicit constants and full interval up to $\eta$ follow below. For $p=2/k$, $a=s=1/2$, a uniformly tiny fixed moment is impossible, even as $k\to\infty$.

## Why it works

CHECKED. On the complement use $(1+q)^p\le(1+q^\eta)^{p/\eta}\le1+(p/\eta)q^\eta$. On the good set replace this bound by $a^p$. Integrate, use minimality and the decreasing secant slope of $1-a^p$.

PROVED implementation in §4. Fix the first nonzero normal coefficient of order $j$, minimize, then rescale both section and prescription. Write $V=\theta U-u$ with a cutoff equal to one near the divisor and zero except on a small set. A weighted square estimate forces the holomorphic difference there to vanish past $j$ if its weight dominates $|z|^{-2(j+1)}$ transversely. Indeed order $j$ would cost $\int dr/r$. For $q=|u/U|$, if $dP=\rho\,dV_0$, $dV_0$ finite, $\rho$ uniformly bounded and $w\ge c\rho^B,\ B>0$, Hölder gives
$$
 E_P q^\eta \le (c^{-1}\!\int q^2 w\,dV_0)^{\eta/2}
 \left(\int \rho^{(2-B\eta)/(2-\eta)}dV_0\right)^{1-\eta/2}
$$
for $B\eta<2$. Smallness and Markov give the required set where $\theta=0$ and $q\le1/2$. Choose the cutoff threshold before taking large degrees.

## Limits

The measure changes with the minimizer. Ordinary small-volume support alone is insufficient. The singular curvature estimates and simultaneous choice of generic fibers were not independently verified. A gain proportional to $p$ alone is not a fixed contraction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. A fractional moment of a trial density cannot exclude rare large winding returns without a moment under the tilted law. Kill a proposed reduction by concentrating its error on that law's heavy set. No jet constraint is known for the Wilson trace.
- Extension problems for pluricanonical forms — PROVED use in the source for ruling out a positive generic Lelong number at sublinear fixed order.
