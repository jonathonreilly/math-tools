---
name: Removing uncontrolled decay constants by joining two sectors
does: Turn all fixed rates on a central ray into an optimized interior estimate with constants independent of the rates.
use_when: A central ray has arbitrarily good asymptotics with unusable constants and nonholomorphic errors are localized.
kind: bound
field: Complex asymptotics
status: proved
checked: CHECKED by Codex — a straight half-plane specialization by direct Cauchy correction and two barriers
source: https://github.com/openai/math/blob/25d68c071b/preprints/uniform-bounds-for-planar-polynomial-limit-cycles-September-24-2026/uniform-bounds-for-planar-polynomial-limit-cycles-September-24-2026.pdf §3, Weighted maximum estimate, especially the two barrier arguments
found: 2026-12-27
---

## Statement

PROVED in a multiscale setting. CHECKED specialization with explicit hypotheses. Let $D=\{z=x+iy:x>0,\ |z|>R\}$, $R>0$. Let $G$ be $C^1$ inside, continuous to the finite boundary, $|G|\le A e^{C|z|}$ inside and $|G|\le A$ on the imaginary sides, $A\ge1,C\ge0$. For every fixed $N>0$ assume $|G(x)|\le A_N e^{-Nx}$ eventually. Suppose $|\bar\partial G|\le A e^{-U}$ on its support $E$, $e^{-U/2}1_E\in L^1\cap L^\infty$, and $K_H=\max(0,\sup_E(Hx-U/2))<\infty$ for every $H>0$. Then
$$\log|G(z)|\le C_0-Hx+\max(HR,K_H),$$
with $C_0$ independent of $H,A_N$ and the onset of real decay. With no sources, $G=0$.

## Why it works

CHECKED. Extend the source $q=e^{Hz}\bar\partial G$ by zero. Its Cauchy transform has sup norm at most $2\|q\|_\infty+\|q\|_1/\pi$ by splitting at radius one. Both norms cost only a constant times $e^{K_H}$ since half the source decay was reserved. Subtract this transform from $e^{Hz}G$ to obtain a holomorphic function.

For fixed $H$ it is bounded on the real ray by choosing $N>H$. On each quadrant subtract from its log modulus the positive harmonic barrier $\delta r^a\cos(a(\theta\mp\pi/4))$, $1<a<2$, using the center of that quadrant. Truncate at infinity then let $\delta\downarrow0$. This proves boundedness with an uncontrolled constant. Now do this on the whole domain with $\delta r^b\cos(b\theta)$, $0<b<1$. Boundedness suffices for this weaker barrier. The real ray is interior, so only the imaginary sides, fixed semicircle and correction remain. Restore the transform.

## Limits

The second step needs both quadrants and a common corrected function. Flatness on the real axis alone is insufficient, as $e^{-z^2}$ shows. The library's sector-flatness lemma improves a fixed rate in a wider sector. Here the input is all rates on one ray and the estimate retains a source penalty. I did not audit the curved changes of variables and source ratios across all levels of §3.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Open as a diagnostic only. For inverse coupling, a nonperturbative $e^{-c\beta}$ term is flat to every power yet fails the required all-exponential-rates premise. A single such term kills the source-free use, even before searching for partition-function zeros.
