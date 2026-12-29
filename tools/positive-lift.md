---
name: A Markov lift with drift-compensated dilution
does: Realize a strictly dissipative linear system by a finite positive chain and preserve its second-order data at vanishing entropy production.
use_when: Observation amplitudes and stationary readout law are free but the response and correlation functions are fixed.
kind: construction
field: Stochastic thermodynamics
status: proved
checked: CHECKED by Codex on the spherical moment, stationary adjoint and hub cancellation. No claim about minimal state counts.
source: https://hexagonmath.org/2612.07509v1 — Unrestricted realization theorem and appendix on positive realization and dilution · [TeX 15](../work/15.txt) lines 638, 648, 81
found: 2026-12-27
---

## Statement

PROVED. For real \(d\times d\) \(B\) with \(D=-(B+B^T)/2>0\), there is a finite complete Markov generator \(Q\) acting on columns with stationary row \(w\), and centered \(Z\) with \(Z^*Z=I,\ QZ=ZB^T,\ Q^\dagger Z=ZB\) in stationary \(L^2\). With \(P_t=e^{tQ}, S=(Q+Q^\dagger)/2\), this realizes \(C=(P_t Z)^*Z=e^{tB}\) and \(R=(P_t Z)^*(-S)Z=e^{tB}D\). The same pair can be realized at fixed finite size with bounded rates, symmetric gap bounded below, and arbitrarily small stationary entropy production.

## Why it works

For \(d\ge2\), let \(q=\|B\|^2/\lambda_{\min}(D)\), \(T=I+B/q\), a strict contraction. On the unit sphere normalize \((1+y^TOx)^m\) to unit integral, with \(O\) orthogonal. Its mean in \(y\) is \(\rho Ox,\ \rho=m/(m+d-1)\) by a beta integral. Choose \(m\) large and \(0<\eta<1\) with \((1-\eta)\rho>\|T\|\). Average \(O\)'s to \(T/((1-\eta)\rho)\) by random signs in an SVD. Mix this kernel with uniform weight \(\eta\) to get \(K\). CITED positive cubature exact through degree \(m+1\) gives nodes \(x_i\), weights \(w_i\). Set \(Q_{ij}=q(w_jK(x_i,x_j)-\delta_{ij})\), \(Z_i=\sqrt d x_i^T\). Both first moments survive. For \(d=1\) use two equiprobable signs switching at \(-B/2\).

CHECKED. Take \(0<r<\min_{i\ne j}Q_{ij}/w_j\). Subtract \(r(\mathbf1 w-I)\), add exits to a hub at \(r\), and returns to \(j\) at \(\epsilon r w_j/(1-\epsilon)\), \(0<\epsilon\le1/2\). Use weights \((\epsilon w,1-\epsilon)\), readout \((Z/\sqrt\epsilon,0)\). Hub flow balances. On centered active functions the exit cancels the subtraction in both directions. The contrast eigenvalue is \(-r/(1-\epsilon)\). Every active stationary flow scales by \(\epsilon\) from the compensated chain, so the sum over edges of net flow times log flow ratio scales likewise.

## Limits

Readout fourth moments grow as \(1/\epsilon\). The construction preserves neither full path laws nor fixed local support.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. Test proposals inferring spectral completeness from selected two-point functions by adding the invisible hub contrast. Failure in this class is a warning only. Fixed Wilson observables and all higher moments impose extra constraints.
