---
name: Determinant winding from paired resolvent residuals
does: Certifies algebraic eigenvalue counts for a finite-rank perturbation using a trace-norm angle budget.
use_when: The bulk resolvent is bounded but direct determinant enclosures lose accuracy with the block size.
kind: computation-to-proof
field: PDE spectral stability
status: proved
checked: Codex checked the corrected residual, phase bound and trace identity. No verifier, profile data or contour enclosures were replayed.
source: https://doi.org/10.5281/zenodo.25648978 §§3.1–3.3, pp. 23–25 and §7
found: 2026-12-26
---

## Statement

**PROVED** analytic certificate. On a complex Hilbert space take a closed densely defined \(A\), \(L=A+UV^*\) with \(U,V:\mathbb C^m\to H\) bounded. Let the interior and boundary of a positively oriented simple piecewise smooth contour be in the resolvent set of \(A\). Set \(R=(z-A)^{-1}, W=I-V^*RU\). On each piece choose trial columns \(Y,Z\) in the domains of \(A,A^*\), respectively. Put \(r=U-(z-A)Y,\ s=V-(\bar z-A^*)Z\), and use any surrogate \(r_0\). Then
\[
 \|W-(I-V^*Y-Z^*r_0)\|_1
 \le \|Z^*(r-r_0)\|_1+\|s\|_{\rm HS}\|R\|\|r\|_{\rm HS}.
\]
For an invertible reference \(W_0\), a uniform bound \(\|W_0^{-1}W-I\|_1\le e<1\) places the argument of \(\det W/\det W_0\) within \(\arcsin e\) of zero. Here \(\|\cdot\|_1\) is nuclear norm. If each piece lies in an open determinant half-plane about a specified ray and successive rays (including the wrap) differ by less than \(\pi/2\), the signed shortest turns of the rays divided by \(2\pi\) sum to the algebraic count for \(L\).

## Why it works

**CHECKED.** Substitute \(RU=Y+Rr,\ V^*R=Z^*+s^*R\) once each. Precondition directly by replacing \(V,Z\) with \(V W_0^{-*}, Z W_0^{-*}\) in the correction, keeping the preconditioned identity term. The sum of the absolute eigenvalues of the relative error is bounded by its nuclear norm, e.g. by triangularization and duality with a diagonal unitary. Each factor \(1+\mu\) turns by at most \(\arcsin|\mu|\). Convexity through zero bounds the sum by \(\arcsin e\). Lift ambiguities at joins are less than \(3\pi/2\), hence no extra full turns. Finally \((\log\det W)'=\operatorname{tr}(W^{-1}V^*R^2 U)=\operatorname{tr}((z-L)^{-1}-R)\) by the finite-rank inverse formula. Integration counts the Riesz rank including Jordan blocks.

## Limits

A bound on operator norm alone loses a factor up to \(m\) in the phase. Count poles of the bulk separately if it is not analytic inside. **CITED** numerical inputs for the paper's rank-201 application. The analytic test does not certify the reported counts without them.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open as a verification device.** After removing the vacuum, try it only if the problematic transfer modes can be isolated above a separately bounded bulk. An unbounded relative nuclear error as the cutoff shrinks kills the test. Even a surviving count gives no control of the full thermal trace by itself.
- **ARGUED · Three-dimensional Euler singularity problem (2026-12-26), untested.** For a proposed similarity profile, first ask whether an analytic bulk with a rigorous resolvent bound can be split off.
