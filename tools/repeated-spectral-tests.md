---
name: Repeated spectral tests with matched error probabilities
does: Upgrade a word estimate on arbitrarily narrow total-energy bands to an operator identity.
use_when: A defect costs squared norm, drifts at most linearly in one spectral coordinate and can be sampled independently of past errors.
kind: rigidity
field: Operator algebras
status: proved
checked: Codex checked the hybrid disintegration, unconditional error sampling and finite loss inequality by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Expected-amenable-subalgebras-preserving-core-commutants-September-23-2026/Expected-amenable-subalgebras-preserving-core-commutants-September-23-2026.pdf §§5–6, uniform energy proposition and repeated tensor tests
found: 2026-12-22
---

## Statement

PROVED (operator argument isolated from the application). Let $X,Y$ be self-adjoint on separable Hilbert spaces $H,K$, $W_s=e^{isY}$, $D=e^{iX\otimes Y}$ and $U$ a contraction on $H\otimes K$. On $H^{\otimes n}\otimes K$ let $U_j$ act on position $j$ and the common $K$, $S_n=\sum X_j$ and
\[
 C=W_{d_n}U_n W_{d_{n-1}}\cdots W_{d_1}U_1 W_{d_0},\quad
 D_* = W_{\sum d_i} e^{i S_n\otimes Y}.
\]
Suppose for every fixed $\eta\in K$ a modulus $\epsilon_\eta(\delta)\to0$ bounds $\|(C-D_*)(\xi\otimes\eta)\|$ for **all** lengths, real shifts and unit $\xi$ supported in any $S_n$ interval of length $\delta$. Then $U=D$.

## Why it works

Disintegrate positions replaced by $D_j$. Each contributes a shift and translates the remaining interval without changing width. Convex expansion now gives the same estimate with $G=(U+D)/2$ at every step. Plancherel with a smooth real even unit $L^2$ bump $g$ of support length $\delta$ gives mean squared error $\le\epsilon^2$ on unrestricted $\xi$ rotated by $e^{itS_n}$, for $t$ of density $|\widehat g|^2$ (unitary convention). Indeed integrate the localized squared bounds on $g(S_n-z)\xi$ over $z$.

A discrepancy gives unit $h,\eta$, $h$ supported in $[-l,l]$, and $c>0$, $0<b\le1$ with $\|(U-D)(e^{itX}h\otimes W_s\eta)\|\ge c$ for $|s|,|t|\le b$. Fix $\epsilon<c/8$ and $A\ge1$ capturing $3/4$ of the time law on $[-A,A]$. At step $j$ feed $e^{i(t-r_j)X}h$ into $W_{s_j}G_jW_{-s_j}$ with fresh independent uniforms $r_j\in[-2A,2A]$, $s_j\in[-B_j,B_j]$, $B_j=b+1+jl$. Share $t$ throughout.

CHECKED. Restrict to $|t-r_j|,|S_{j-1}-s_j|\le b$. On ideal histories with $|t|\le A$ the capture probability is $a_j=b^2/(2AB_j)$. On **every** error fiber it is at most $a_j$, even outside the ideal spectrum. Thus the ideal captured discrepancy has root mean square at least $\sqrt{3a_j/4}\,c$, and the perturbation costs at most $2\epsilon\sqrt{a_j}$. The restriction commutes with the fresh step. Since $\|v\|^2-\|Gv\|^2\ge\|(U-D)v\|^2/4$, at length $m$,
\[
 1\ge\tfrac14(\sqrt3 c/2-2\epsilon)^2\sum_{j=1}^m a_j .
\]
The harmonic sum diverges.

## Limits

A separate modulus for each length is inadequate. The paper obtains uniformity using a fixed space of states and a CITED binormal-state identity. That input was not rebuilt. Sampling several independently drifting coordinates may give summable probabilities.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as an error test for repeated slab comparisons. Fix a physical-time slice, isolate one additive spectral label and test whether a centered, gauge-invariant gluing defect has the same width modulus after any number of gluings. Kill the route if two opposite large labels of small total energy already give order-one error. An exact identity alone gives no strict contraction or separation from U(1).
