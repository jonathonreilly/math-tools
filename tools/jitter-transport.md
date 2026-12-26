---
name: Transporting a nonzero response by diagonal perturbations
does: Force signal along a resolvent path despite arbitrary cancellation from the background.
use_when: A short path retains nonzero cross entries under all allowed small diagonal changes.
kind: bound
field: Random Schrödinger operators
status: proved
checked: Computed explicit separation and iterated conditional success without preserving past components (Codex, by hand)
source: OpenAI 261 [§6, resolvent path and propagation by jitters](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in a cell. CHECKED scalar form. In each of $m$ successive steps let $x$ be the current component and $a,b,c,x$ complex and known before a fresh uniform $\zeta\in[-w,w]$, $w>0$. Suppose $|c|\ge\kappa>0$ and $1/2\le|1+b\zeta|\le3/2$ throughout. Pass to

$$
 y=a-\frac{cx\zeta}{1+b\zeta}.
$$

With probability at least $4^{-m}$, the final component is at least $(\kappa w/9)^m |x_{\rm start}|$ in modulus. If $m=O(\log L)$ and $\kappa w\ge L^{-C}$, the guaranteed fraction is at least $\exp[-O((\log L)^2)]$.

## Why it works

CHECKED. Values on $[-w,-w/2]$ and $[w/2,w]$ differ across the intervals by at least $4\kappa w|x|/9$, by subtraction of the two fractions. If any point of the first interval is smaller than a quarter of this in modulus, the second interval succeeds everywhere. Otherwise the first succeeds. Iterate using only the current component.

PROVED application. With $G$ the current inverse and $u=Gf$, perturb the diagonal at $i$ to send $u_i$ to the next component $j$, taking $a=u_j,\ b=G_{ii},\ c=G_{ji}$. Condition on off-path variables and set future path perturbations to zero in each intermediate matrix. A uniform inverse difference bound preserves the edge hypotheses.

## Limits

ARGUED. The path must be chosen without seeing the unused draws, usually with distinct sites. Subsequent changes may undo earlier components. A nearest-neighbor route of polynomial length loses the attractive scale. I did not verify the paper's whole construction of the short path.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. No direct use for a partition upper bound. On a gauge-projected sector even a local diagonal perturbation may cease to have rank one. A zero coupling enforced by symmetry kills transport.
