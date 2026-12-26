---
name: Distance roof for a wall-independent flux bound
does: Use a distance subgraph to remove sidewall contributions and control the remaining traction by a cone.
use_when: A balance law has unknown side flux and a pointwise slope condition on interior cuts.
kind: bound
field: Granular mechanics
status: proved
checked: CHECKED by Codex by computing the oriented roof flux and area factor
source: https://mathpreprints.org/PTGHZ.MGFZJ/ v1 Theorem 1(1B) equation (18) p. 10 and proof §3 p. 11
found: 2026-12-26
---

## Statement

**PROVED.** In \(D\times(0,H)\), \(D\) bounded Lipschitz in the plane, use downward \(z\) and symmetric stress with \(\operatorname{div}(\sigma e_z)=w\) constant. Let \(0<\varphi<\pi/2,\ c\ge0,\ h=\min(H,\mathrm{dist}(x,\partial D)\cot\varphi)\), \(S=\{h<H\}\). Require Gauss–Green with integrable normal traces on \(H-h<z<H\), and on its sloping face \(|(\sigma n)_{\tan}|\le(n^T\sigma n)\tan\varphi+c\). Let \(q_0\) denote top \(\sigma_{zz}\). Then the integral of bottom \(\sigma_{zz}\) is at least
\[
 w\int_D h+\int_{D\setminus S}q_0-c\cot\varphi\,|S|.
\]

## Why it works

**CHECKED.** The test solid contacts the sidewall only along a rim. Distance has unit gradient almost everywhere. On its roof \(n_z=-\sin\varphi\) and the tangential projection of \(e_z\) has length \(\cos\varphi\). Thus the normal stress cancels exactly in the upper bound for vertical traction, leaving \(c\cos\varphi\). Multiply by area ratio \(\csc\varphi\) and apply balance. In a deep disk of radius \(R\), \(\int h=\pi R^3\cot\varphi/3\).

## Limits

An almost-everywhere bulk cone condition alone needs justification on this chosen zero-volume surface. I did not check the exponential multipliers, discrete simulations or optimum over stress fields.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A periodic torus has no loaded base and there is no comparable sign condition for the renormalized stress on a cut.
