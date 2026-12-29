---
name: Compact angular moment obstruction
does: Rule out positive Legendre spectra using three weak coefficients on a single compact window.
use_when: An infinite spin sum resists differentiation and a mixed coefficient grows on widening test windows.
kind: bound
field: Scattering theory
status: proved
checked: CHECKED by Codex for finite differences, defect elimination and the logarithmic ratio
source: https://hexagonmath.org/2612.07461v1 §3, partial-wave inequality and §5, residual measure window
found: 2026-12-28
---

## Statement

PROVED. Suppose $\sigma_J$ for nonnegative even integers $J$ are positive measures on $(0,\infty)$ with locally finite sum. For each nonnegative $W\in C_c^\infty((0,\infty))$ and sufficiently small $h\ge0$ suppose
\[
 F_{-h}(W)=\sum_J\int W(r)P_J(1-hr/2)\,d\sigma_J
 =D_0(W)-hD_1(W)+h^2D_2(W)+o_W(h^2)
\]
with Legendre $P_J(1)=1$. Then
\[
 D_1(W)^2\le D_0(W)\,[4D_2(W)+D_1(rW)/2].
\]
The same proof permits all nonnegative integer spins and requires only the expansions at $W$ and $rW$.

PROVED application. Suppose $D_0=8\xi$ with $\xi$ finite positive nonzero on $(0,A]$, $A<\infty$, and
\[
 D_m(W)=\int b^m\int_0^b W(r)k_m(r/b)\,\frac{dr}{r}\,d\xi(b),\quad m=1,2,
\]
where $k_m$ are bounded measurable with limits $4/3,3/5$ respectively at zero. No such positive representation exists.

## Why it works

Put $L_J=J(J+1)$, $a=rL_J/4$, $c=r^2L_J(L_J-2)/64$ and write $P=P_J(1-hr/2)$. CHECKED. On the window $|P|\le1$. The derivative of a Legendre polynomial is a positive combination of lower Legendre polynomials. Applying this twice gives $|P_J^{(j)}(x)|\le P_J^{(j)}(1)$ for $j=1,2$. Thus $(1-P)/h\ge0$ and $0\le(P-1+ha)/h^2\le c$. Fatou first gives $\int Wa\le D_1(W)$ with the spin sum implicit. In the second difference the defect $(D_1(W)-\int Wa)/h$ adds to a nonnegative quantity. Finiteness forces equality. Fatou and then domination identify the second moment as $\int Wc=D_2(W)$. Use Cauchy and $a^2=4c+ra/2$.

Take $0\le W_\epsilon\le1$, zero below $\epsilon$, one on $[2\epsilon,A]$, smoothly cut off above $A$. Put $M_j=\int b^j\,d\xi$, $L=\log(A/\epsilon)$. The transition at the lower edge costs at most $\|k_m\|_\infty\log2$ inside each integral. Divide by $L$ and use dominated convergence. Then $D_0\to8M_0$, $D_1/L\to4M_1/3$, $D_2/L\to3M_2/5$ and $D_1(rW_\epsilon)$ stays bounded. CHECKED the ratio of left to right is asymptotic to $5M_1^2L/(54M_0M_2)$.

## Limits

Take the small-angle limit on each fixed compact window first. The violating window depends on the law. The application to photon amplitudes is conditional on the source's isolated flat four-dimensional Abelian Dirac block, full specified parity projection and auxiliary analyticity, dispersion and cut separation assumptions. I did not verify the auxiliary amplitudes or exclusion of other exchanges.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open as a consistency test. For positive time spectra replace the Legendre differences by those of $e^{-hE}$. A finite second difference on a fixed smeared window forces exact first moments by the same argument. Reject any approximation producing $D_1^2>2D_0D_2$ in that convention. Passing this test does not imply spectral support away from zero.
