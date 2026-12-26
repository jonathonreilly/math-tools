---
name: Transporting a worst second difference along a segment
does: Convert a single near-identity contraction radius on the unit sphere to a global quadratic smoothness estimate.
use_when: A point of large discrete curvature can be transported to every nearby center but the tangent direction moves.
kind: rigidity
field: Banach space geometry
status: proved
checked: CHECKED loss under transport, subdivision and dual inequality by hand. Did not rebuild the cited dual inheritance theorem.
source: https://hexagonmath.org/2612.08115v1 §§2–4, especially the first upper bound and uniform convergence of second differences
found: 2026-12-26
---

## Statement

PROVED. On a nonzero real or complex Banach space suppose for some \(0<\epsilon<1,\delta>0\) every pair of unit vectors \(x,y\) of distance at most \(\delta\) admits a linear contraction \(T\) sending \(x\) to \(y\) with \(\|I-T\|\le\epsilon\). Set \(F=\|\cdot\|^2/2,\ \Delta_hF(x)=F(x+h)+F(x-h)-2F(x)\), \(\tau=1-\epsilon,\ \rho=\min(1/2,\delta/4)\). Then
\[
 \Delta_hF(x)\le32\tau^{-2}(1+2/\rho)\|h\|^2 .
\]
The paper gets a positive lower constant from the dual and hence Hilbert isomorphism.

## Why it works

CHECKED. At scale \(a>0\) write \(Q_a(x,v)=\Delta_{av}F(x)/a^2\) and \(A=\sup Q_a\) on pairs of unit vectors. Pick a pair above \((1+\epsilon)A/2\). Convexity applied to \(v=\tau(Tv/\tau)+\epsilon((I-T)v/\epsilon)\) gives \(Q_a(x,Tv/\tau)>A/2\). For \(|s|\le\rho\), transport the normalized \(z=x+sv\) back to \(x\), using \(1/2\le\|z\|\le3/2\). Contractivity, homogeneity and monotonicity on rays give \(Q_b(z,v)\ge\tau^2 A/32\) at \(b=2a/\tau\). Choose \((n-1)b\le\rho<nb\). The exact identity
\[
 Q_{nb}(x,v)=n^{-2}\sum_{|j|<n}(n-|j|)Q_b(x+jbv,v)
\]
and \(Q_{nb}\le1+2/(nb)\) bound \(A\). For a dual upper constant \(M_*\), apply Fenchel at a norming functional plus and minus a perturbation \(k\). Maximizing \(2\Re k(h)-M_*\|k\|_*^2\) gives the lower constant \(1/M_*\).

## Limits

A bound on \(\|T^{-1}\|\) alone fails. CITED uniform convexity and smoothness supply the dual inheritance. When the condition holds for every \(\epsilon\), transport gives equicontinuity and the same subdivision compares rationally related small scales. One radius alone does not provide that modulus.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Test a proposal to transport an extremal Hessian estimate along background fields. It needs a contraction between normalized centers with displacement strictly below one uniformly in the cutoff. Gauge transformations move only inside a single orbit, so those alone fail.
