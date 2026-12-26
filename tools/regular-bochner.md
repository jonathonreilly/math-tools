---
name: Removing a singular drift by a regular Ricci current
does: Convert a harmonic potential equation into a nonnegative Hessian integral with a smooth boundary flux even where the lapse vanishes.
use_when: The coefficient cancelling the drift has a pole at the boundary but the Ricci equation provides another formula.
kind: rigidity
field: Riemannian geometry
status: proved
checked: Codex by hand, the contraction and cancellation of the first derivative
source: https://hexagonmath.org/2612.08139v1 §7 remaining electric field and rigidity of the limiting section
found: 2026-12-26
---

## Statement

PROVED, extracted identity. Let $h$ be a smooth Riemannian metric, $u$ harmonic, and $N,p$ smooth with $N>0$ inside, $p>0$ up to the boundary. Suppose $dN=p\,du$ and in the interior
$$
 \operatorname{Ric}=(p/N)\nabla^2u+|du|^2 h-du\otimes du .
$$
With $u$ smooth to the boundary, the current $\xi=d|du|^2/N$ extends smoothly as $2\operatorname{Ric}(\nabla u,\cdot)/p$, and $\operatorname{div}\xi=2|\nabla^2u|^2/N$ in the interior. Vanishing total outward flux along a smooth compact exhaustion, counting all boundary components, forces $\nabla^2u=0$.

## Why it works

CHECKED. On contraction with $\nabla u$ the last two tensors cancel. Use $2\nabla^2u(\nabla u,\cdot)=d|du|^2$. Bochner gives $\Delta |du|^2=2|\nabla^2u|^2+(p/N)\langle d|du|^2,du\rangle$. Differentiating $1/N$ cancels the drift exactly. Integrate away from the zero face and pass to the smooth flux limit. Nonnegativity suffices on every fixed compact set.

## Limits

The Ricci identity and vanishing total flux are indispensable. The paper obtains the inner cancellation by Gauss–Bonnet and sharp area equality. I did not check its global curvature estimates or the inverse transformation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The required tensor identity is much stronger than reflection positivity.
