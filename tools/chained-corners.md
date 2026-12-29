---
name: "Compatible inversion of two transfer differences"
does: "Invert a bordered product of singular transfer differences and a coupled edge system without forming the full Jacobian."
use_when: "Two unital maps have different invariant weights related by the corner matrix."
kind: computation-to-proof
field: "Tensor networks"
status: proved
checked: "CHECKED by Codex. Substituted the two centered solutions and eliminated the second edge variable."
source: "https://hexagonmath.org/2612.07327v1 § Generalized Two-Scale Preconditioner and Non-Normal Conditioning, invertibility theorem"
found: 2026-12-28
---

## Statement

**PROVED** for the preconditioner. Work over \(\mathbb R\) or \(\mathbb C\) with ordinary transpose. Take \(C\in GL_n,\ \lambda\ne0\), \(L_v=(CC^t)^2,\ L_h=(C^t C)^2,\ \mathrm{tr}L_v=1\). Linear maps \(E_i\) on \(n\times n\) matrices fix the identity, preserve \(f_i(X)=\mathrm{tr}(L_i X)\), and have simple eigenvalue 1. Put \(D_i=E_i-I,\ \ell(X)=f_v(XC^{-1})\). Then for arbitrary \(R,b\) there is a unique \(X,\mu\) with
\[
 -\lambda D_v(C D_h(C^{-1}X)C^{-1})C-\mu C=R,\qquad\ell(X)=b .
\]
After subtracting any linear dependence on these solved variables from the edge data \(A,B\) of size \(m\times n\), solve \(K V-\lambda U C=A,\ K^t U-\lambda V C^t=B\) uniquely if \(K\) is \(m\times m\) and \(KK^t,\lambda^2CC^t\) have disjoint spectra.

## Why it works

**CHECKED.** Put \(\mu=-\ell(R)\). Solve \(D_v Z=-(R+\mu C)C^{-1}/\lambda\) with \(f_v Z=0\), then \(D_h W=C^{-1}ZC\) with \(f_h W=0\). Each restriction to the centered hyperplane is invertible. The second compatibility is automatic since \(CL_h C^{-1}=L_v\). Set \(X=CW+bC\). For the edges solve \(KK^t U-\lambda^2 UCC^t=KB+\lambda AC^t\), then \(V=(K^tU-B)C^{-t}/\lambda\).

## Limits

The product replaces a bulk term in the true derivative. Invertibility here does not certify the full Newton step. Both reduced resolvents, corner condition number and Sylvester separation in singular norm matter. A spectral distance need not bound the inverse norm in a nonnormal problem. I did not check moving-frame estimates or benchmarks.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No current direct use. Testing a truncated boundary solver requires a uniform estimate of the omitted derivative first. A near-one second eigenvalue already makes inversion expensive in an abelian toy model.
