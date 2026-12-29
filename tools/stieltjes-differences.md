---
name: Individual differences from a product of two moment transforms
does: Recovers the first difference of convolution coefficients from their cumulative asymptotic without differentiating a remainder.
use_when: A response is expressed by adjacent coefficients and only positive-measure transforms are controlled.
kind: bound
field: Tauberian theory and statistical mechanics
status: proved
checked: Codex checked the interpolation identity, weighted squeeze and cancellation constant. Positivity of the model quotient is cited.
source: https://doi.org/10.5281/zenodo.25646294 Proposition 2.1 and §5, pp. 2–5
found: 2026-12-27
---

## Statement

**PROVED** Let \(X,Y\) be the transforms \(\int_{[0,1]}(1-qx)^{-1}d\mu(x)\) of two finite nonzero positive measures. Set \(C_n=[q^n]XY,\ S_n=\sum_{j\le n}C_j\). If \(S_n\) is regularly varying of index \(1-b\), \(0<b<1\), then
\[
C_n\sim (1-b)S_n/n,\qquad C_{n-1}-C_n\sim b(1-b)S_n/n^2.
\]

## Why it works

**CHECKED** Divide the coefficient by \(n+1\). For atoms \(x,y\), \(\int_0^1(vx+(1-v)y)^n\,dv=\sum_{j=0}^nx^jy^{n-j}/(n+1)\), including \(x=y\). Thus \(L_n=C_n/(n+1)\) is a moment sequence. Bound \(L_n\) below by the average with weights \(j+1\) on \(n<j\le vn\) and above by that on \(n/v<j\le n\). Multiply by \(n^2/S_n\) and send \(v\downarrow1\) to obtain \(1-b\). Since \(L_{n-1}-L_n\) is also decreasing by its integral representation, the same squeeze without weights yields \(n(L_{n-1}-L_n)/L_n\to 1+b\). Subtracting \(L_n\) from \(n(L_{n-1}-L_n)\) gives the second claim.

**PROVED** In the paper a change of bond measure and a **CITED** positive-real-part result give the second transform via conjugate Herglotz kernels. A finite-volume coefficient identity converts the derivative to \(2n(C_{n-1}-C_n)\). Passing fixed coefficients avoids differentiating a thermodynamic limit.

## Limits

**CHECKED** At \(b=0\) the leading term cancels. Regular variation alone does not control small oscillations of individual differences. The initial cumulative asymptotic and positivity of both measures must be established independently. I did not verify the critical scaling inputs.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct gap use seen. Check for a second positive moment representation of the coupling response before applying the squeeze. Even regular variation of coefficients would not itself prove exponential decay.
