---
name: Selecting extremizers by deforming the critical exponent
does: Recover several statistics of near extremizers from the gradient of a monotone critical surface.
use_when: The critical parameter is rough and optimizing one statistic destroys another.
kind: rigidity
field: Kakeya theory
status: conditional
checked: Codex proved the pointwise sandwich and near-support conclusion by hand. BV approximate differentiability is an input.
source: https://arxiv.org/html/2610.17090v1 §8.2.1 on family 074, critical exponent selection
found: 2026-12-22
---

## Statement

**CITED** application, **CHECKED** abstract criterion. On an open box in $\mathbb R^m$ suppose $H=\phi+u$ with $\phi$ continuously differentiable and $u$ finite and coordinatewise monotone, with directions fixed by coordinate. At any point $x$ of approximate differentiability with approximate limit equal to the actual value, $H$ is ordinarily differentiable with the same derivative. Such points have full measure by local bounded variation and the BV differentiation theorem.

Suppose vectors $s_n$ satisfy for every small fixed $t>0$ and every coordinate $i$,
\[
 H(x\pm te_i)\ge H(x)\pm t(s_n)_i-o_n(1)
\]
for both signs. At any of these good points $s_n\to\nabla H(x)$. Thus perturbing each scale cost in a critical inequality makes the statistics multiplying the perturbations identifiable along a common near-extremizing sequence.

## Why it works

Subtract $\phi$ and reverse the decreasing axes. For displacement $h$ put $r=|h|$. Bracket $x+h$ by a good point in each of the boxes $x+h+[0,\epsilon r]^m$ and $x+h-[0,\epsilon r]^m$. They lie in a ball of radius $(1+\sqrt m\epsilon)r$. The density-one condition guarantees both intersections for fixed $\epsilon>0$ and sufficiently small $r$. Monotonicity traps the value between the two affine approximations with additional error at most $\|\nabla_{\rm ap}u\|\sqrt m\epsilon r+o(r)$. Let $\epsilon$ decrease after $r$. Now apply the two support inequalities, first taking the sequence limit superior and inferior at fixed $t$, then sending $t$ to zero.

## Limits

BV alone does not control exceptional thin sets pointwise. Monotonicity must hold for the representative being tested. The argument neither supplies near-supports nor ensures differentiability at a specified physical coupling. The multiscale geometry in the Kakeya application was not checked.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** Deform a worst bridge ratio by penalties for commutator size and concentration near the boundary. Test whether the same sequence of functions gives both one-sided supports at nearby parameters. A diverging observable or an optimizer available only at a prescribed singular parameter defeats selection.
- Higher-dimensional Kakeya estimates (2026-12-22) — **ARGUED, untested.** Choose deformation parameters for several clustering statistics. A scale-dependent deformation for which comparisons lose a fixed power at each shift spoils the derivative test.
