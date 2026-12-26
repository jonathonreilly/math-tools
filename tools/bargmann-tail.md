---
name: Affine Bargmann transfer for a periodized interaction
does: Realize a sum of long range pair interactions exactly in a trace with a known determinant factor.
use_when: A residual log interaction is an exponentially decaying series with polynomial factors and the two nearest blocks can be handled locally.
kind: construction
field: Statistical mechanics and operator theory
status: proved
checked: Codex checked the delay, trace factor and scalar cycle by expansion. The paper's stability estimates for its specific signed weights were not rebuilt.
source: 237.05 exact propagation of the interaction tail https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Signed-cylinder-propagation-and-marked-polygons-on-the-honeycomb-lattice-September-26-2026/build/sections/c7-06-compact.tex#L102-L237
found: 2026-12-22
---

## Statement

**PROVED** Use the holomorphic symmetric Fock space over complex sequence coordinates with normalized monomials \(z^\alpha/\sqrt{\alpha!}\). Take a trace class matrix \(A\) with \(4\|A\|_1<1\) (the paper takes damped Jordan blocks), bounded linear rows \(G_j\) and vectors \(H_j\). Set \(K_j f(z)=e^{G_jz}f(Az+H_j)\). For a cycle of \(n\ge1\) factors in increasing order,
\[
 \mathrm{tr}(K_0\cdots K_{n-1})
 =\frac{\exp(\sum_{j=0}^{n-1}G_j z_j)}{\det(1-A^n)},
 \qquad z_{j+1}=Az_j+H_j,\quad z_n=z_0.
\]
Each edge costs at most \((1-4\|A\|_1)^{-1}\exp[c(\|G_j\|^2+\|H_j\|^2)]\) in trace norm for a universal \(c\).

To encode the pair log \(g_v e^{-Ds}h_u\) for separations of two or more blocks of width \(b\), take \(A=e^{-bD}\),
\(G_j=\sum_{(t,v)\in Y_j}g_v e^{-D(t+b/2)}\),
\(H_j=\sum_{(t,u)\in Y_{j-1}} e^{-D(3b/2-t)}h_u\), \(0\le t<b\).
Finite labels, uniformly bounded Jordan sizes and nilpotent parts, diagonal rates \(c_0 l,\ l\ge1,\ c_0>0\), bounded multiplicities and polynomially growing entries suffice for large \(b\).

## Why it works

**CHECKED** Substitute \(z_j=\sum_{k\ge0}A^k H_{j-1-k}\) on the repeated cycle. This counts \(s=(k+2)b+t_v-t_u\) with every periodic image once in the forward direction. For one mode, \(n=1\), the monomial trace sums \(\sum_{r\ge k\ge0}\binom rk A^{r-k}(GH)^k/k!=e^{GH/(1-A)}/(1-A)\).

**PROVED** In finite dimension the coherent-state Gaussian diagonal gives the affine fixed point and determinant. Factor a single map as \(e^{Gz}f(z/2)\) acting on the outside of composition by \(4A\), followed on the inside by \(f(z/2+H)\). Weyl translations bound the two damped maps. Symmetric tensor powers sum in trace norm in the middle, allowing finite-mode truncation.

## Limits

An operator on the full block state needs square integrability of its remaining kernel after the displayed exponential cost. The residual determinant must be removed or canceled between identical tails. No claim that a generic power-law kernel has a uniformly cheap realization.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a blocked time action, retain short interactions exactly and test the longer connected two-slice terms for a common realization on both tori. Kill the proposal if the required mode trace norm grows with transverse area in cutoff units, or higher connected terms consume the remaining stability bound. This representation alone also works for abelian Gaussian modes.
