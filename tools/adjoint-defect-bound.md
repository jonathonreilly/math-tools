---
name: Removing a finite coercivity defect by approximate adjoints
does: Certify an inverse norm from a multiplier estimate with finitely many losses and a joint adjoint residual smaller than one.
use_when: A skew drift needs a nontrivial test multiplier and the remaining bad directions are available only numerically.
kind: computation-to-proof
field: Hydrodynamic stability
status: proved
checked: Codex derived the quadratic norm bound and checked the divergence correction
source: https://mathpreprints.org/RMSBK.DPWTN/v1.pdf §§8.1–8.3, (8.6)–(8.10) and Theorem 8.6, pp. 11–18
found: 2026-12-26
---

## Statement

PROVED (operator form of the certificate). Let \(A:D\subset X\to X'\) on a real Hilbert space be Fredholm of index zero with its domain norm. Let \(q\) be a bounded coercive quadratic form, \(T:X\to X\) linear, \(\|Tu\|\le t\sqrt{q(u)}\), \(t>0\). For \(b_j>0,\ \ell_j\in X'\), finitely many, require on \(D\)
\[
 (Au)(Tu)\ge q(u)-\sum_j b_j\ell_j(u)^2 .
\]
Find \(Z_j\in X\) such that \(r_j(u)=(Au)(Z_j)-\ell_j(u)\) extends continuously to \(X\). Let \(z,r\) bound the norms of \(x\mapsto\sum x_j\sqrt{b_j} Z_j\) into \(X\) and \(x\mapsto\sum x_j\sqrt{b_j}r_j\) into the dual of the \(\sqrt q\)-norm, both from Euclidean space. If \(0\le r<1\) then \(A\) is bijective and
\[
 \sqrt{q(A^{-1}f)}\le
 \frac{t+2zr+\sqrt{(t+2zr)^2+4(1-r^2)z^2}}{2(1-r^2)}\|f\|_{X'}.
\]

## Why it works

CHECKED. For \(V=\sqrt{q(u)}\), the weighted vector of bad evaluations has norm at most \(z\|Au\|+rV\) by duality. Thus \(V^2\le t\|Au\|V+(z\|Au\|+rV)^2\). First set \(Au=0\) and use the index, then take the positive root.

PROVED application. For the horizontal wave \((k_x,k_z)\), \(k_x\ne0\), multiply wall-normal velocity \(v=u_2\) and wall-normal vorticity \(ik_zu_1-ik_xu_3\) by \(1+i\tau(y)\operatorname{sgn} k_x\) with odd, bounded, nondecreasing \(C^{1,1}\) profile zero on the core and constant at each end. CHECKED. Reconstruction adds \(-\tau'v\operatorname{sgn}(k_x)(k_x,0,k_z)/|k|^2\) to the naively multiplied velocity. Its horizontal divergence cancels the vertical derivative of the multiplier exactly. The leading real contribution of \(ik_xy\) is now \( |k_x|y\tau|u|^2\). Derivative errors live in the transition zone. Zero streamwise modes need a different weight on transverse rolls.

## Limits

No surjectivity without the index or a substitute. A collection of individually small errors need not have small **joint** norm. The paper's computer-assisted base solution and bounds on the actual residual matrices were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open on a restricted coarse scale. For a normalized transfer \(R\) with the vacuum removed, try \(A=I-R\) and a coercive estimate losing only explicit representation modes. Test whether the weighted residual Gram norm stays below one and the inverse bound stays finite along the actual cutoffs. A growing certificate dimension or uncontrolled excited trace defeats the spectral application. The companion adjoint-trace-test gives explicit sufficient thresholds with a trial vector. No uniform Wilson inputs are supplied.
