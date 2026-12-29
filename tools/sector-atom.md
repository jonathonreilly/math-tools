---
name: "Pin a Gaussian cost by exchanging the periods"
does: "A fixed atom in a positive Fourier representation forces the two aspect-ratio exponents to coincide."
use_when: "A rotated partition sum has known one-direction energies and many positive dual sectors."
kind: rigidity
field: "Six-vertex model and spin chains"
status: proved
checked: "CHECKED by Codex. Derived the finite-mode bound and tested its two-sector limit. The limiting measures and Bethe asymptotics are inputs."
source: "https://hexagonmath.org/2612.07430v1 §5, sector weights and variance proof, with §3"
found: 2026-12-28
---

## Statement

**PROVED** in the paper’s setting. The following form isolates the implication. For \(x\ge1\) let \(\nu_x\ge b\delta_0\) be positive measures on \(\mathbb R/(2\pi\mathbb Z)\) with total mass at most \(M\), where \(0<b\le M<\infty\) are fixed. Suppose for each integer \(m\ge1\)
\[
 \int e^{imq}\,d\nu_x(q)=e^{(u-v)m^2 x} A_m(x),\qquad
 1\le A_m(x)\le K_m<\infty
\]
with real constants \(u,v\). Then \(u=v\). No uniform control of \(K_m\) as \(m\) grows is needed.

**PROVED / CITED.** In §5 rotation gives this equation with \(u=2/\sigma^2,\ v=\pi,\ A_m=C_{m0}(1,x)\), \(b=1\), \(M=C_{00}(1,1)\), and \(\nu_x=\nu_{0,x,1/x}\). The unit atom is the leading transfer contribution. The energy calculation in §3 fixes one cost. The paper uses earlier trace bounds and sector convergence arguments.

## Why it works

**CHECKED.** The mass bound for mode one gives \(u\le v\). For any integer \(A>1\) integrate \(A^{-1}|\sum_{j=0}^{A-1}e^{ijq}|^2\). Its value at zero is \(A\), and the sum of its nonconstant Fourier weights is \(A-1\). Hence
\[
 \max_{1\le m<A}|\widehat\nu_x(m)|\ \ge\ (bA-M)/(A-1).
\]
Fix \(A>M/b\) before taking \(x\to\infty\). Strict inequality \(u<v\) would send all these finitely many coefficients to zero.

## Limits

**CHECKED.** A bound on mass for each aspect ratio separately is insufficient. For example \(e^x\delta_0\) loses uniformity and defeats the first-mode upper bound. On a group of order two there is only one nonconstant character. Its integral is at least \(2b-M\), which can be zero.

## Tried on

- **Yang–Mills (2026-12-28)** **CHECKED, failed for center labels alone.** Equal masses \(b,b\) on the SU(2) center give the required atom and zero parity signal. **ARGUED, open.** A larger family would need a positive measure from the same physical trace in every representation. Test positivity and a common atom after projecting out external charges. Even success would identify a coefficient, with a separate estimate needed for the excited trace. The circle argument already works for abelian data.
