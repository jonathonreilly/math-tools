---
name: Half-integer Gram expansion and diagonal subtraction
does: Convert a divided difference of a hyperbolic function into positive squares and detect when atomic data force divergence.
use_when: An energy bound uses a log-frequency periodogram and an infinite resolvent sum.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED the expansion, convergence for finite measures and a counterexample to the finite-window use in §4. See finite-window-dual.md for a separate repair.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper11/paper11.pdf Lemma 1.2 pp. 2–4, §4 step 3 pp. 5–6
found: 2026-12-28
---

## Statement

PROVED (Lemma 1.2). Set $a_k=k+1/2$, $b_k(x)=2a_k/(a_k^2+x^2)$, $k\ge0$. Then
\[
G(x,y)=\pi\frac{y\tanh(\pi y)-x\tanh(\pi x)}{y^2-x^2}
=\tfrac12\sum_{k\ge0}b_k(x)b_k(y)
\]
with continuous extension at $x^2=y^2$. For a finite real signed measure $\sigma$, its $G$-energy equals $\frac12\sum_k(\int b_k\,d\sigma)^2$.

CHECKED correction for a finite atomic window. If $\alpha=\sum_i c_i\delta_{x_i}$ with distinct real sites and real coefficients, $W>0$, use $d\sigma=|\widehat\alpha(\omega)|^2d\omega/(2\pi W)$. Then
$\int b_k\,d\sigma=W^{-1}\sum_{i,j} c_ic_j e^{-a_k|x_i-x_j|}\to W^{-1}\sum_i c_i^2$.
Consequently the infinite energy diverges whenever the window is nonzero.

## Why it works

CHECKED. Logarithmically differentiate the product for $\cosh(\pi x)$ (CITED) and subtract at $x,y$. Absolute convergence for finite measures follows from $|b_k|\le 2/a_k$. For a discrete input use the inverse transform of the resolvent, including $i=j$. To keep only nonzero separations subtract $\sum_i c_i^2/W$ from **each** moment before squaring. For this fixed finite window the remaining moments decay exponentially. A single nonzero atom already gives the discrepancy.

## Limits

CHECKED. The finite-window bridge on p. 6 uses the unsubtracted spectrum although its pair variables require positive separation. A subsequent limit cannot make an infinite sum finite at a fixed window. CHECKED. A fixed finite test avoids that obstruction. The companion finite-window-dual.md derives the replacement window estimate and gives an integer certificate for the dual sign. Its analytic steps are hand arguments.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth trying as a check on any spectral sum over lattice slices. Test a single eigenvalue first. The unsubtracted use fails. A subtraction changing positivity cannot be inserted silently.
