---
name: Tree increments for a one-sided minimum-norm problem
does: Upper-bound a simultaneous positive displacement cost from an entrywise lower covariance comparison.
use_when: Correlated constraints sit on a rooted tree and the inverse covariance is badly conditioned.
kind: bound
field: Convex optimization and Gaussian processes
status: proved
checked: Codex checked the dual cone, ancestor summation and equality for a single active root. Graph-specific numerical claims were not checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000088-unconditional-key-agreement-concrete/unconditional-key-agreement-concrete.pdf §17.2, Lemma 17.5, pp. 55–56
found: 2026-12-22
---

## Statement

**PROVED** (finite tree argument in §17.2). Let the rows $a_w$ of a real matrix $A$ be indexed by a finite rooted tree, with $C=AA^T$ positive definite. Assume positive $p_w,t_w$ with
$$
 C_{ij}\ge p_i p_j\sum_{w\preceq i,\ w\preceq j}t_w
$$
entrywise, where ancestry includes the vertex itself. For $y\ge0$, write $b_w=y_w/p_w$ and set the root's parent value to zero. Then
$$
 \min_{Ah\ge y}\|h\|^2\le
 \sum_w\frac{(b_w-b_{\mathrm{parent}(w)})_+^2}{t_w}.
$$
The source uses weights depending only on depth. **CHECKED** the displayed vertex-dependent form by the same argument.

## Why it works

**CHECKED**. Full row rank gives strict feasibility. The minimizing $h=A^T\lambda$ has nonnegative multipliers and $\|h\|^2=\lambda^TC\lambda=\lambda^Ty$ by complementary slackness. Put $s_w=\sum_{i\succeq w}p_i\lambda_i$. Expanding the common ancestor sum yields $\sum t_ws_w^2\le\|h\|^2$, while $\lambda^Ty=\sum s_w(b_w-b_{\rm parent})$. Discard negative increments, apply weighted Cauchy–Schwarz and cancel $\|h\|$ if positive. For the exact ancestor covariance and constant $b_w=b\ge0$, the root alone costs $b^2/t_{\rm root}$, giving equality.

## Limits

**CHECKED**. Entrywise domination suffices only because the multipliers have one sign. For a root and child take $A=\left(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\right)$ with all weights one and target $(1,0)$. This gives the exact ancestor covariance. Inequalities cost one, but equalities cost two. To sum over neighborhoods one must still count their multiplicities.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for a multiscale Gaussian majorant of bad-block displacements. First compute the covariance of sibling observables including the gauge constraints. A nonpositive cross entry rules out a positive root weight. Next sum the squared positive increments over all branches at each physical scale. This tests a cost estimate and provides no nonabelian separation by itself.
- Gaussian free field level-set percolation (2026-12-22) — **ARGUED**, untested for lower bounds on simultaneous excursion probabilities via Cameron–Martin shifts. Check shared Green function lower bounds before fitting the increments.
