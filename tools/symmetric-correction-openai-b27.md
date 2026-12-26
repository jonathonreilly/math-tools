---
name: Noncommuting quadratic covariance correction
does: Selects a stable symmetric root in a prescribed spectral interval and controls its commutators.
use_when: A signed first variation pairs with an indefinite matrix and the correction also enters the covariance.
kind: algebraic
field: Convex geometry and matrix analysis
status: proved
checked: Codex checked the square expansion, sign of the branch, spectral box and commutator constants by hand. Scalar profiles were not recertified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mahler-Conjecture-for-General-Convex-Bodies-September-22-2026/paper.pdf §3, equation (8) and covariance update, §7, equations (25)–(27)
found: 2026-12-26
---

## Statement

**CHECKED** standalone form of a **PROVED** step. Let $C,K$ be real symmetric matrices of the same finite size, $\lambda,m>0$, $-1<t_-\le t_+$, $\Delta=C^2-4\lambda K$. Assume
\[
 C+2\lambda t_+ I\preceq0,\quad \Delta\succeq m^2I,\quad
 (C+2\lambda t_+ I)^2\preceq\Delta\preceq(C+2\lambda t_- I)^2 .
\]
With $A\circ B=(AB+BA)/2$, the choice
\[
 T=(-C-\sqrt\Delta)/(2\lambda)
\]
lies between $t_-I$ and $t_+I$, $I+T$ is positive definite and
$\lambda T^2+C\circ T+K=0$. It is the unique symmetric solution with $H=-C-2\lambda T\succeq0$. Put $t_c=(t_++t_-)/2,t_r=(t_+-t_-)/2$. For any real $M$,
\[
 m^2\|[M,T]\|_{\rm HS}^2\le
 \tfrac54\|[M,K+t_c C]\|_{\rm HS}^2+5t_r^2\|[M,C]\|_{\rm HS}^2 .
\]
If $C,K$ depend continuously on $T$ throughout the closed box, with uniform hypotheses, there is at least one self-consistent solution by Brouwer. Uniqueness here concerns frozen data only.

## Why it works

**CITED** operator monotonicity of positive square root applied to the sandwich bounds $H=\sqrt\Delta$ by the negatives of the two endpoint matrices. Expand $H^2$ retaining both orders of the mixed product. Commuting $M$ through the equation gives
\[
 H\circ[M,T]=[M,K]+T\circ[M,C].
\]
The multipliers in an $H$ basis are $(h_i+h_j)/2\ge m$ even on skew matrices. Split off $t_c I$, bound the remaining Jordan map by $t_r$ and apply Young's inequality. Thus in a term $\operatorname{tr}((S-I)(K+T\circ C))$ one gets $-\lambda\operatorname{tr}(ST^2)+\lambda\operatorname{tr}(T^2)$ with no sign assumption on $S-I$.

## Limits

A positive discriminant alone gives neither the box nor a commutator bound uniform as $m\to0$. The negative branch is essential to the sign of $H$. The paper takes $\lambda=.65$, $t_-=-.022$, $t_+=.064$, $m=.352$. Its profile inequalities and the inward estimate for simultaneous changes of coordinates are additional inputs. The scalar and segment programs were not run.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Compare two blocked Gaussian references after projecting gauge directions out. Check both endpoint inequalities and the discriminant gap on the lowest transverse modes on both tori. If the correction depends on the period, compute its log-determinant mismatch before taking any limit. The gain must survive the commutator cost and uncancelled extensive terms. A commuting quadratic reference alone also fits the abelian control.

