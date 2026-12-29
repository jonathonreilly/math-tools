---
name: "A closed adjoint for a signed tensor fixed point"
does: "Differentiate a finite-bond fixed value by a single corner contraction even when the linearization is singular."
use_when: "Two edge equations hold with bilinear reflection symmetries and a fourth-power corner normalization."
kind: algebraic
field: "Tensor networks"
status: proved
checked: "CHECKED by Codex. Checked the right fixed weights, four corner coefficients and normalization. No replay of the reported Lean components."
source: "https://hexagonmath.org/2612.07405v1 §§2–3, right fixed point, trace covariance and stationarity theorems"
found: 2026-12-28
---

## Statement

**PROVED.** Over \(\mathbb R\) or \(\mathbb C\) use ordinary transposes. Let \(A_p,B_p,C\) be \(n\times n\), \(C\) invertible, and write \(A,B\) for vertical stacks indexed by \(p=1,\ldots,d\). Require \(A^tA=B^tB=I\), \(G=CC^t,\ H=C^t C,\ \mathrm{tr}(G^2)=1\). For signs \(\eta_p=\pm1\) require
\[
 A_pG=\eta_p GA_p^t,\quad B_pH=\eta_p HB_p^t,\quad
 T_{eswn}=\eta_w\eta_n\eta_e\eta_s T_{wnes}.
\]
Here \(T\) denotes the paper's already signed tensor. Define the block matrix
\[
 M_{en}(T)=\sum_{w,s} T_{wnes} C B_s^t C^{-1} A_w C .
\]
Suppose \(M B=\lambda A C,\ M^t A=\lambda B C^t\). Along any differentiable solution branch through this point with \(A^t\dot A=B^t\dot B=0\) at the point,
\[
 \dot\lambda=\mathrm{tr}(C^t C C^t A^t M(\dot T) B)
\]
where the factors in \(M(\dot T)\) are frozen.

## Why it works

**CHECKED.** Pair the derivative of \(MB-\lambda AC\) with \(A C C^t C\) by transpose trace. The coefficient of \(\dot\lambda\) is \(-\mathrm{tr}G^2=-1\). Reflection gives \(\sum A_pG^2A_p^t=G(\sum A_p^t A_p)G=G^2\) and likewise for \(B,H\). With \(W=C^t C C^t\), the two numerator occurrences of \(C\) in \(M\) each give \(+\lambda\mathrm{tr}(W\dot C)\). The explicit term gives its negative. For the inverse term use \(-C^{-1}\dot C C^{-1}\), reflect the four edges and rotate \((w,n,e,s)\) by two slots. The signs cancel with those of \(T\), leaving \(-\mathrm{tr}(C^t\dot C C^t A^t M B)\), the other negative.

**PROVED** in the paper for edge variations by rotating the three unchanged legs. The two inner terms reduce to \(\lambda\mathrm{tr}(G^2 A^t\dot A)\) and \(\lambda\mathrm{tr}(H^2\dot B^t B)\), and the outer terms vanish by the edge equations.

## Limits

No differentiable branch follows from this adjoint alone. The dimension is fixed. A stationary value can have truncation bias. I did not check the numerical solvers, all edge-index steps or formal files.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** A candidate way to differentiate paired finite-bond approximations to \(16\log Z(D)-\log Z(2D)\). Kill it if the only residual estimate pays a fixed error per cell, giving a \(D^4\) loss. One needs a correlated error for both volumes and a justified reduction from four dimensions. No such bound here.
