---
name: Sharp normal trace square for transverse traceless tensors
does: Recover the minimum weighted energy for a prescribed normal component by solving one scalar Dirichlet problem.
use_when: A boundary Jacobi correction has the wrong sign and the bulk tensor satisfies divergence and trace constraints.
kind: bound
field: Static geometry and geometric inequalities
status: proved
checked: Codex derived orthogonality to the zero-trace fiber and checked orientations and decay by hand.
source: OpenAI math [260.08 §2, static operators and §5, weighted TT square](https://github.com/openai/math/blob/25d68c071b/preprints/A-local-Penrose-inequality-for-conformal-perturbations-of-Schwarzschild-anti-de-Sitter-data-October-5-2026/paper.pdf) and [260.03 §39, quadratic estimate for the local anti-de Sitter problem](https://github.com/openai/math/blob/25d68c071b/preprints/Spacetime-Penrose-inequalities-enclosing-area-charge-and-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Take $m>0$, the positive root $a$ of $1+a^2-2m/a=0$, and $g=ds^2+r^2\sigma$ on $[0,\infty)\times S^2$, $\sigma$ unit round, $r(0)=a$, $N=r'>0$ for $s>0$, $N^2=1+r^2-2m/r$. Set $S=\{s=0\}$, $\kappa=N'(0)=a+m/a^2$, $B=\mathrm{Ric}+3g$, $D=-\Delta_S+2\kappa/a$ with $\Delta=\operatorname{div}\nabla$. Let $k$ be smooth symmetric, divergence free and trace free, with finitely many rotation types and $|k|_g=O(r^{-\gamma})$, $\gamma>3/2$. Solve
\[
 (\Delta_g-3)v=0,\qquad v|_S=D^{-1}k_{ss},\qquad v\longrightarrow0 .
\]
The unique decaying solution gives $Q=\nabla^2v-vB$, divergence free and trace free with $Q_{ss}|_S=k_{ss}|_S$. Exactly
\[
 \int N |k|^2dV-\kappa\int_S vDv\,dA=\int N|k-Q|^2dV .
\]
There is no sign requirement on the trace datum $k_{ss}$.

## Why it works

**CHECKED** The identities $\nabla^2N=NB$, $\operatorname{div}B=0$ and $\operatorname{tr}B=3$ imply the constraints on $Q$ by commuting derivatives. Tangential tracing on the totally geodesic boundary gives $Q_{ss}=Dv$. Put $\omega=N\,dv-v\,dN$. Mixed terms drop out of its symmetric gradient, leaving $NQ$. Against any divergence-free symmetric $h$ of the stated decay the inner boundary pairing equals $+\kappa\int_S v h_{ss}$ since both outer normal and $\omega^\sharp$ point along signed multiples of $-\partial_s$. At infinity the pairing costs $O(r^2r^{-\gamma}r^{-2})$. Thus $k-Q$ is orthogonal to $Q$ in the weighted norm, and pairing with $Q$ evaluates its norm.

## Limits

**PROVED** Finite-mode inversion and differentiated $r^{-3}$ decay are supplied in §3 of 260.08. I did not check the weighted existence theory. The threshold comes from $N\,dV\asymp r^3ds\,dA_\sigma$ at infinity. Replacing the static pair or dropping either constraint requires a new derivation.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Try to lift the response at a periodic seam into the orthogonal complement of gauge-invariant test functions by a weighted divergence. The first check is whether any winding observable pairs nontrivially with the proposed divergence-free remainder. A nonzero pairing defeats exact cancellation. Untested, and no cutoff-independent trace inverse is known here.
- **ARGUED** Quantitative Penrose stability (2026-12-28) — The square controls distance to the minimizing extension. It does not control motion within that family. Test degree one first.
