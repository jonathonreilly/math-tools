---
name: Averaging conditional curvature over a retained sublevel
does: Get pointwise lower free-energy curvature and a relative entropy correction without uniform estimates on every exterior.
use_when: A typical block has a Gaussian chart and rare boundary conditions make its normalization uncontrollable.
kind: bound
field: Wilson lattice gauge theory
status: proved
checked: Codex checked the conditional variance inequality, gauge dimension, chart powers and entropy direction by hand. The full geometric chart and global pressure comparison were not independently certified.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 44–51, in particular pp. 46–49 and 51)
found: 2026-12-26
---

## Statement

PROVED. Take a fixed compact matrix Lie group of positive real dimension \(d\) in a faithful unitary representation of dimension \(n\). On a periodic four-dimensional cube of side \(R\) with product Haar probability put \(S=\sum_f(1-\operatorname{Re}\operatorname{tr}U_f/n)\), one term per geometric face, \(P_R(x)=R^{-4}\log\int e^{-xS}\), \(\pi_x\) the tilted probability. For sufficiently large \(B\), \(k=\lfloor B^{1/40}\rfloor,\ R\ge k^2,\ c_0=3d/2\),
\[
 x^2P_R''(x)\ge c_0-C/k\quad(B/2\le x\le4B),\qquad
 \int_B^{2B}|x^2P_R''(x)-c_0|\,dx/x\le C\log B/k.
\]
Consequently for \(b,c\in[B,2B]\)
\[
 R^{-4}D_{\rm KL}(\pi_c\Vert\pi_b)\ge(c_0-C/k)(b/c-1-\log(b/c)).
\]
The constant may depend on the fixed group and realization.

## Why it works

CHECKED transferable step. Condition on an exterior \(\mathcal E\) making the interior contributions \(S_i\) independent, with total \(S\) equal to their sum plus an exterior term. For each boundary admitting a favorable event \(A_i\), let \(A_i\subseteq T_i\) and \(\operatorname{Var}(xS_i\mid\mathcal E,T_i)\ge v_i\ge0\). Then
\[
 \operatorname{Var}(xS)\ge\sum_i E[v_i\Pr(A_i\mid\mathcal E)] .
\]
Condition first on the exterior, then on the indicator of \(T_i\). Where \(A_i\) is impossible set its term to zero. This pays the unconditional probability of missing the smaller event. On the retained event a density ratio bounded below by \(a\) preserves at least \(a\) times the comparison variance by minimizing squared distance from a constant. A uniform error \(\epsilon\) in the random variable costs at most \(\epsilon\) in standard deviation.

PROVED application. Tile by complete boxes with \(k\) intervals per axis. Fix boundary links. Of \(4k(k-1)^3\) interior edges, gauge away \((k-1)^4\) incoming forest links. The last links to the upper boundary remain free. With \(j=(3k+1)(k-1)^3\) the remaining quadratic curl energy \(Q\) has positive Hessian in \(dj\) variables, since a curl-free variation has constant boundary potential propagated along the forest. Put \(H=k^6/B\). For a boundary with \(S_i\le H/32\) possible, the tree and strip estimates put the nonlinear and quadratic sublevels up to \(4H\) in a chart of radius \(O(k^{3/2}\sqrt H)\). Thus the cubic Taylor cost is \(O(Bk^4(k^{3/2}\sqrt H)^3)=O(k^{-5/2})\). The Haar Jacobian costs less. Take \(T_i=\{Q\le H\}\), containing \(A_i=\{S_i\le H/32\}\). Under the comparison Gaussian \(x(Q-\min Q)\) has law \(\chi^2_{dj}/2\), with exponentially small truncation error since \(xH\) has order \(k^6\). A global identity-ball lower bound on the partition function and convexity give \(E S_i=O(k^4\log B/B)\). Markov loses \(O(\log B/k^2)\) of the blocks.

## Limits

CHECKED. For \(g=P_R+c_0\log x\), the paper's two-sided pressure comparison gives oscillation \(O(\log B/k)\) on the enlarged interval by using the same Hessian there. The lower curvature gives \(g''\ge-C/(kB^2)\). Add a small quadratic and take interior secants for \(|xg'|=O(\log B/k)\). Integrate \(xg''\) and bound its negative part to obtain the absolute integral. This yields no pointwise upper variance. The entropy bound follows by convexity of \(P_R+(c_0-C/k)\log x\), taking the tangent at \(c\).

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worth trying when the larger torus has been computed at \(c\) but is needed at \(b\). In the full defect its log partition function is subtracted, so the entropy above is a saving. Check the residual \(R^4(b/c-1-\log(b/c))/k\) before claiming order-one precision. It may diverge. For common bare coupling \(b=c\) this correction is identically zero. Open for a sharper comparison.
