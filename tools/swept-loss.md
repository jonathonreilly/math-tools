---
name: Summing a moving-boundary loss by swept volume
does: Bound cumulative error from sampling an old zero-trace field on the next boundary, even when individual steps jump.
use_when: A nested discrete flow preserves an optimum to first order on a fixed surface but the minimizing surface itself changes.
kind: multiscale
field: Variational flows
status: proved
checked: Codex replaced the paper’s large-step split by a direct concavity estimate and checked which phase supplies density.
source: OpenAI math [260.10 §4, cumulative error in the discrete evolution](https://github.com/openai/math/blob/25d68c071b/preprints/Conformal-flow-and-the-Riemannian-Penrose-inequality-with-minimizing-frontiers-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** In the conformal flow of 260.10 the loss through bounded time $T$ with mesh $\epsilon$ is $O_T(\sqrt\epsilon+\epsilon^{\alpha/(2n)})$ from a two-size split, where $0<\alpha\le1$ controls the old velocity near its zero set.

**CHECKED** Sharper abstract version. Let $K_0\subset\cdots\subset K_m$ be closed filled sets in one metric measure space with compact boundaries and $\mu(K_m\setminus K_0)\le V$. Assume at each new boundary point $x\in\partial K_j$ and $0<r\le r_0$ that $\mu(B_r(x)\cap K_j)\ge c r^n$, $c,r_0>0$, $n\ge1$. Suppose $v_{j-1}$ vanishes on $K_{j-1}$, is bounded by $M$, and satisfies $|v_{j-1}(x)|\le L\,d(x,K_{j-1})^\alpha$ within $r_0$ of that set. If $\sum h_j\le T$, $0<h_j\le h$ and
\[
 0\le A_{j-1}-A_j\le B h_j\sup_{\partial K_j}|v_{j-1}|,
\]
then, with $p=\alpha/n$,
\[
 A_0-A_m\le B c^{-p}\max(L,M/r_0^\alpha)\,T^{1-p}(hV)^p .
\]

## Why it works

**CHECKED** At distance $d>0$ from the old set, all new filled mass in the open ball of radius $\min(d,r_0)$ is fresh. Hence $\Delta_j=\mu(K_j\setminus K_{j-1})\ge c\min(d,r_0)^n$. This bounds the supremum by $c^{-p}\max(L,M/r_0^\alpha)\Delta_j^p$. Weighted concavity gives $\sum h_j\Delta_j^p\le T^{1-p}(\sum h_j\Delta_j)^p$ and nesting gives $\sum h_j\Delta_j\le hV$. This uses only new-side density.

**PROVED** In the paper, test previous minimality against the new enclosure. Bernoulli’s inequality for the conformal area power gives the one-step bound because the previous velocity is nonpositive.

## Limits

**ARGUED** Constants are for a fixed finite time horizon. Without nesting use the sum of all fresh volumes, which may diverge. Uniform bounds on the modulus and density are essential. I did not independently establish the compactness of the discrete flow.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — For a nested family of excluded block events, first bound the charge on a newly activated event by a power of its probability. A unit jump on an arbitrarily rare event defeats the required modulus. No direct implication for a seam score.
- **ARGUED** Singular geometric flows (2026-12-28) — Test the estimate on a jumping minimizing hull before assuming smooth evolution. Open for nonnested updates.
