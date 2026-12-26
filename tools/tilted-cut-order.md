---
name: Folded Gaussian order for tilted cut energies
does: Compares absolute sampled cut sums under partition-function tilts with independent folded Gaussians.
use_when: Gaussian disorder, disjoint cut coordinates and exact sign flips occur together.
kind: comparison
field: Spin glasses
status: proved
checked: Codex checked the change of law, folding and one-bundle sign test.
source: https://hexagonmath.org/pdf/2612.07437v1#page=1, Theorem 1 and §2
found: 2026-12-25
---

## Statement

PROVED (Pei). On a finite connected loopless multigraph use independent Gaussian edges $J_e\sim N(0,v_e)$ with $v_e>0$. For $\beta\ge0$, real $n$, tilt by $Z(J)^n/\mathbb E Z(J)^n$, then draw free signs with weights $e^{\beta\sum_{e=xy}J_e\sigma_x\sigma_y}$, partition function $Z$, and no field. Take nonempty pairwise edge-disjoint cuts $C_i=\delta A_i$ and $w_i=\sum_{e\in C_i}v_e$. For $n<1$,
\[
 \left(\left|\sum_{e=xy\in C_i}J_e\sigma_x\sigma_y\right|\right)_i
 \preceq_{\rm st} (|N_i|)_i,\qquad N_i\sim N(\beta w_i,w_i)\ \text{independent}.
\]
This tests every bounded coordinatewise increasing function. Equality holds at one. The order reverses for $n>1$.

## Why it works

PROVED. Absorb the sampled signs into the couplings. The remaining nonlinear weight is $Z^{n-1}$. Whiten and project onto orthogonal cut directions. After the Gaussian factors are removed, the marginal is log concave below one by Prékopa and log convex above one by Hölder. Flipping each shore makes it separately even. Fold the signs and use association under the product reference.

## Limits

CHECKED. One parallel bundle already gives the residual factor $\cosh(\beta b)^{n-1}$. The comparison is with tilt one, without an ordering of all pairs of tilts. Disjointness alone is insufficient unless each set admits the separate sign change.

## Tried on

- Yang–Mills (2026-12-25) — CHECKED, direct transfer failed. A removable sign sheet has zero pairing with closed cycles. The relevant nontrivial centre twist does not, and the Wilson coupling is fixed. Test this pairing before estimating the tilted law.
