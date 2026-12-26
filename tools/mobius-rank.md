---
name: Finite tilt tests against low-rank response
does: Use separated binary tilts and a moment lower bound to exclude one shared low-dimensional response space.
use_when: A fitted value is allowed to vary under tilts but the same functional must read all tests.
kind: rigidity
field: Spin glass response
status: proved
checked: Degree doubling, coefficient losses and exact contradiction by hand (Codex)
source: https://hexagonmath.org/2612.08058v1 Appendix B, Lemma 10, equations (39)–(41), pp. 21–22
found: 2026-12-26
---

## Statement

PROVED inside the interpolation argument. CHECKED standalone version. Let $r\ge1$, $0<\tau<1$, $0<\delta\le1$, and $2r$ points $t_j$ in $[-\tau,\tau]$ have mutual distances at least $\delta$. Let $a_0$ be a random variable in $[-1,1]$, $V\subset L^2$ of dimension at most $r$ containing 1, $\Pi$ its orthogonal projection, and $L$ a linear functional on $V$ with $L1=1,\|L\|\le B$. Let $K$ be a probability on $[-1,1]$ with moment matrix $(\int a^{i+j}dK)_{0\le i,j\le r}\succeq\lambda I$, $\lambda>0$. Put $f_t(a)=(a+t)/(1+ta)$. If for every $j$
\[
 \|(1-\Pi)f_{t_j}(a_0)\|_2,\quad
 |L\Pi f_{t_j}(a_0)-\int f_{t_j}\,dK|\ \le \epsilon ,
\]
then $\epsilon\ge c(r,\tau,B)\lambda\,\delta^{r(r-1)+r(2r-1)}$ with positive constant independent of the two laws.

## Why it works

CHECKED. Put $Q_s=\prod_{j\le s}(1+t_j a)$. The polynomials $Q_s,Q_sf_{t_j}$ form a basis through degree $s$ with inverse coefficient norm $O_{s,\tau}(\delta^{-s(s-1)/2})$. Evaluate at zero and $s$ fixed distinct interior positive points. Subtract $t_j$ times the first function from the others after division by $Q_s$. The resulting Cauchy determinant contains one parameter Vandermonde and bounded nonzero factors.

A unit dependence among $1,\Pi f_{t_1},\ldots,\Pi f_{t_r}$ gives $P/Q_r$ of norm $O_r(\epsilon)$ at $a_0$, with coefficient norm of $P$ at least $c\delta^{r(r-1)/2}$ and bounded above. Therefore $P^2/Q_{2r}$ has $L^2$ norm $O_{r,\tau}(\epsilon)$ there but integral at least $c\lambda\delta^{r(r-1)}$ under $K$. Expand it in the second basis and apply the same $L$. The discrepancy costs $O(\epsilon\delta^{-r(2r-1)})$.

## Limits

The exponent deteriorates quadratically with rank. The paper first discards large Jacobian minors by change of variables, then uses random coordinates, clipping and a net of functionals. I did not audit all these probability bounds or the CITED metastate dichotomy.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Shortlist as a falsifier for finite-rank models of a cut. Probe $a$ equal to a normalized trace under a positive affine reweighting and check the actual response law first. A collapsing moment eigenvalue or different readouts voids the test. See the worked test in [coverage](../coverage/2026-12-26.md).
