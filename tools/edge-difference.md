---
name: Spectral edge mass from one frozen comparison
does: Convert two nearby diagonal resolvent comparisons with a common smooth reference into a sharp local projector bound.
use_when: The reference varies smoothly in a square-root parameter while individual resolvent estimates have a large background.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED by Codex by bounding the scalar difference directly and tracking the spectral sum.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Deterministic-nonbipartite-Ramanujan-graphs-in-every-fixed-degree-September-23-2026/paper.pdf §8, projector estimate from diagonal comparison and reference derivative
found: 2026-12-26
---

## Statement

**PROVED mechanism, CHECKED explicit constants.** Let \(H\) be self-adjoint with spectrum in \((-t,\infty)\) and \(-t\) in its resolvent set. For a unit vector \(p\) put \(g(u)=\langle p,(H+uI)^{-1}p\rangle\). Suppose \(0<w\le t<t'\le Cw,\ t'-t\ge cw>0\), and \(|g(u)-F(h_u)|\le B\) at both points, with the **same** \(L\)-Lipschitz \(F\) and \(|h_t-h_{t'}|\le A\sqrt w\). Then
\[
 \langle p,1_{(-\infty,w]}(H)p\rangle
 \le \frac{(1+C)^2}{c}\left(LA\,w^{3/2}+2Bw\right).
\]

## Why it works

At every spectral value \(x\) the divided difference is \(1/((x+t)(x+t'))\), positive and at least \(1/((1+C)^2 w^2)\) when \(x\le w\). Integrate and subtract the same reference twice. **CHECKED.** The bound applies to slightly negative eigenvalues as well. In the paper \(H=2\sqrt{d-1}I-\sigma A\) off constants and \(u=(1-\sqrt{d-1}h)^2/h\) on one branch. The pairing is frozen while differentiating its reference. The boundary correction has a dominant single coordinate, whose ideal matching has zero uncentered diagonal because it has no fixed points.

## Limits

A pointwise bound \(B\gg\sqrt w\) loses the \(3/2\) exponent. Two unrelated references give no such estimate. Summing over sites costs dimension unless one has a trace budget. The spectral argument is checked independently of the construction of the frozen comparison.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), open.** Use weighted resolvent differences at two physical shifts on the full transfer spectrum. See [two-shift trace bound](shifted-trace.md) for a sufficient estimate. Reject any argument which only bounds individual diagonal entries after summing over a diverging number of modes.
