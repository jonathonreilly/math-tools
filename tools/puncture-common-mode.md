---
name: Removing the shared logarithmic mode of two Poisson responses
does: Bound the Schur residual uniformly while both response energies diverge at a shrinking hole.
use_when: Two loads drive aligned flows through a periodic cell with a vanishing Dirichlet inclusion.
kind: comparison
field: Electrokinetics
status: proved
checked: CHECKED by Codex by subtracting the mean load and testing the residual equation
source: https://mathpreprints.org/TJGWC.JLRLD/ v1 §4 proof step 5 p. 16
found: 2026-12-26
---

## Statement

**PROVED** for a conical Poisson–Boltzmann load. **CHECKED** more generally on a fixed square two-torus of side \(L\) with a disk of radius \(a\) removed. Write \(u_f\) for the periodic solution of \(-\Delta u=f\) vanishing on the hole. Fix real \(f\in L^q\) on the whole torus, \(q>1\), mean \(m\ne0\). For \(B_{fg}=\int\nabla u_f\cdot\nabla u_g\) and whole-torus mean-zero \(F\) solving \(-\Delta F=f-m\),
\[
 0\le B_{ff}-B_{f1}^2/B_{11}\le\|\nabla F\|_2^2,\quad
 B_{11}=\frac{L^4}{2\pi}\log(L/a)+O(1),\quad B_{f1}=mB_{11}+O_f(1).
\]

## Why it works

**CHECKED.** The left expression minimizes the energy of \(u_f-c u_1\). Test \(c=m\), extend the difference by zero and test the whole-torus equation to get the bound by Cauchy–Schwarz. With \(-\Delta G=\delta_0-L^{-2}\) and mean zero, the unit solution is \(L^2[(2\pi)^{-1}\log(L/a)+G_{\rm reg}(0)-G]+O_L(a)\) by the maximum principle. Integrate against \(1,f\). The logarithm lies in every finite \(L^p\).

## Limits

**CITED** existence of a conical solution with \(e^v=O(|x|^{-2\xi})\), \(0<\xi<1\), supplies the paper's \(f\). No uniformity as \(\xi\uparrow1\). I did not check the other cell models or simulations.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** The common singular direction is scalar. An abelian Green function already exhibits this cancellation.
