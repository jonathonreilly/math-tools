---
name: Summable localization errors from delayed radii
does: Turn square-summable energy drops into finite path length when the available radius can grow only geometrically.
use_when: A gradient bound has a Gaussian tail and each new region must be propagated from an earlier one.
kind: multiscale
field: Geometric evolution equations
status: proved
checked: CHECKED by Codex by deriving the geometric convolution and both cases of the energy telescoping estimate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tangent-flow-uniqueness-2026-09-24/paper.pdf §9.3, uniform finite-prefix length bound (flow.tex)
found: 2026-12-22
---

## Statement

PROVED. Let $1> E_0\ge\cdots\ge E_{n+1}\ge0$, $a_j=\sqrt{E_j-E_{j+1}}$, $Q>1$, $R>0$, $0<\eta<c<\theta\le1/2$. Set $R_{-1}=R/Q$ and
$$
 R_j=\min(QR_{j-1},\sqrt{8\log(1/a_j)})
$$
with infinite second term at zero. Suppose $E_{j+1}^{1-\theta}\le C(a_j+e^{-(1-\eta)R_j^2/8})$ throughout. Put $p=(\theta-c)/(1-c)$, $q=Q^2$, $\kappa=(1-\eta)/(1-c)$ and $h=\kappa/8$. For sufficiently small $E_0$,
$$
 \sum_{j=0}^n a_j\le 2\left(C_1 E_0^p+
 \frac{e^{-hR^2}}{1-e^{-h(q-1)R^2}}\right)
$$
with $C_1$ depending only on $C,\theta,c$.

## Why it works

When the tail is at most $a_j^{1-c}$, raising to $1/(1-c)$ gives $E_{j+1}^{1-p}\lesssim a_j$. CHECKED. If $v=E_{j+1}\ge u/2>0$ for $u=E_j$, then $u^p-v^p\ge p u^{p-1}a_j^2\gtrsim a_j$. Otherwise the drop in $E^p$ dominates $\sqrt u$ since $p<1/2$ (zero terms are harmless).

On every other step $a_j<e^{-hR_j^2}=\max(e^{-hq^j R^2},\max_{i\le j}a_i^{\kappa q^{j-i}})$. Its own term cannot win since $\kappa>1$. Bound the maximum by the sum over earlier indices plus the initial term. CHECKED. For $d=\sqrt{E_0}\in(0,1)$ the earlier terms cost at most $d^{\kappa q-1}/(1-d^{\kappa(q-1)})$ times the whole length, using $q^\ell\ge q+(\ell-1)(q-1)$ for $\ell\ge1$. Absorb when this is at most half. The case $d=0$ is immediate.

## Limits

The local inequality must hold at the recursively reachable radii. The argument alone does not propagate a graph or establish that inequality. At $Q=1$ a fixed tail can recur forever. I did not verify the geometric bootstrap.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use yet. A scale-by-scale action would need a monotone small energy with a gradient inequality on the reachable blocks. A bounded pressure alone supplies no such drops. Reject a proposed energy if its successive differences change sign or the tail exponent fails $\eta<c<\theta$ uniformly.
- Uniqueness of noncompact tangent flows (2026-12-22) — ARGUED, open beyond the source setting. Check whether the attainable radius multiplier stays strictly above one after interior losses.
