---
name: Realizing a band extremizer by distributing derivatives
does: Convert polynomial extrapolation growth into the sharp small-data rate for real compactly supported drives.
use_when: A Fourier transform is measured on one fixed window and extrapolated to another under a fixed derivative budget.
kind: bound
field: Inverse problems and mathematical physics
status: proved
checked: CHECKED by hand the parity reduction, convolution cost and choice of degree. No numerical extremal constant computed.
source: https://hexagonmath.org/2612.08104v1 §§1–4, especially Matching real drives
found: 2026-12-26
---

## Statement

PROVED. Take real \(V\in C_c^\infty((-1,1)^2)\) with \(\sum_{|\alpha|\le3}\|\partial^\alpha V\|_2^2\le1\), and \(F(\omega,k)=\int V(t,x)e^{i(\omega t-kx)}\,dt\,dx\). Write \(P_p=(\sqrt{1+p^2},p)\), \(d\mu(p)=dp/(4\pi\sqrt{1+p^2})\). Measure \(B=\|F(P_p+P_q)\|_2\) on \(D=[1,2]\times[-2,-1]\), and \(A=\|F(P_p-P_q)\|_2\) on \(T=[3,4]\times[-4,-3]\), using product \(\mu\). Let \(K=\pm(P_p+P_q)(D)\) denote the union with its reflection, \(S=(P_p-P_q)(T)\), and \(R_n=\max_{\deg P\le n,\ \|P\|_{\infty,K}\le1}\|P\|_{\infty,S}\) with total degree. For \(L=\log(1/\delta)\),
\[
 \lim_{\delta\downarrow0}\frac{\log L}{L}\log\frac{\sup_{B\le\delta} A}{\delta}
 =\sup_{n\ge1}\frac{\log R_n}{n}\in[\operatorname{arcosh}8,\operatorname{arcosh}16].
\]

## Why it works

A Taylor truncation costs at most \(2\,12^{n+1}/(n+1)!\). Inward sectors and Markov’s inequality convert sup to weighted \(L^2\) at loss \(O(n^2)\). Powers of any fixed extremizer show the normalized logs converge to the supremum.

CHECKED lower mechanism. Rotate to a real maximizer and keep its even or odd part, whichever retains half the target peak. Multiply the odd choice by \(i\). For a radial smooth probability bump \(\rho\) supported in the half-unit disk convolve \(N=n+4\) copies of \(N^2\rho(N\cdot)\). Its transform is \(1+O(1/N)\) on the fixed windows. Apply the polynomial in \(i\partial_t,-i\partial_x\). The result is real. Put each of up to \(n+3\) derivatives on its own factor in \(L^1\), keeping one untouched in \(L^2\). This costs at most \(N\|\rho\|_2(CN)^{n+3}\). Monomial coefficient sum is exponential by the interior rectangle and Chebyshev expansion. Scaling by a constant times \(\delta\) works for \(n=\lfloor L/\log L\rfloor\) since \(L-n\log n\) dominates any fixed multiple of \(n\).

## Limits

This is a linearized massive Klein–Gordon kernel calculation in one space dimension. A count of particles at nonzero signal does not supply the complex difference norm. Shrinking windows or growing support can destroy the constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Useful as a falsifier for linear reconstruction of missing momentum bands. A proposed Lipschitz continuation should survive these bump tests with fixed supports and windows. No analogous entire transform bound established for interacting fields, and the method would also apply to free fields.
