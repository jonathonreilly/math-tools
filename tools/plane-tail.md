---
name: A trace obstruction from escaping potential limits
does: Exclude an admissible potential using an anomalously slow tail on a set of zero volume.
use_when: Translated bulk equations fix the asymptotic energy but symmetry reveals a hidden channel on a plane.
kind: counterexample
field: Spectral theory and density functional theory
status: proved
checked: CHECKED here from the weak-star limit assumption through the trace contradiction
source: [Family 278, §6, exterior form convergence and fixed-density obstruction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Coulomb-Ground-State-Density-without-Kohn-Sham-Ensemble-Representation-September-25-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED implication. Let $V=V_c+V_b$ real on $\mathbb R^3$, $V_c\in L^{3/2}$, $V_b\in L^\infty$. Suppose every local weak-star subsequential limit of $V_b(y+\cdot)$ as $|y|\to\infty$ is the same constant $c>0$. If $g\in H^1$ solves $(-\Delta/2+V)g=0$ weakly, then for every $0<a<\sqrt{2c}$ its plane trace satisfies
\[
 \int_{\mathbb R^2}e^{2a|x'|}|g(x',0)|^2dx'<\infty .
\]
In particular an eventual lower bound $|g(x',0)|\ge C e^{-k|x'|}|x'|^\gamma$ with $C>0$, $\gamma\in\mathbb R$ and $0<k<\sqrt{2c}$ contradicts these data.

## Why it works

CHECKED. On each fixed ball the translated critical part tends to zero in $L^{3/2}$. The bounded part converges uniformly against squares in the unit $H^1_0$ ball since those squares are precompact in $L^1$. Patch with $\sum\chi_j^2=1$, $\sum|\nabla\chi_j|^2\le K$. The error is at most $\eta(\|\nabla u\|^2+(1+K)\|u\|^2)$ sufficiently far out. For an exterior cutoff $\chi$ put $W=\chi\exp(a\min(\sqrt{1+|x|^2},T))$. The equation gives $q_V[Wg]=\frac12\int |g|^2|\nabla W|^2\le(a^2/2)\|Wg\|^2+C_\chi$. Absorb both errors with $a^2/2<c$, take a weak $H^1$ limit, then take the trace. Choose $a>k$.

## Limits

One must identify limits along **all** escaping sequences, even centers a bounded distance from the plane. In the paper $c=d+k^2/2$ and the odd orbital vanishes there. The remaining density has a slower nonzero subleading channel. I did not independently establish the channel coefficient or all translation limits.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested as a falsifier only. A seam-supported state could escape a bulk estimate. First test whether the candidate energy controls a trace on that seam with a cutoff-independent constant. Without such control there is no contradiction.
