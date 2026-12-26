---
name: One character in a filtered quotient
does: Turns a cyclic shift of bounded valuation cost into an exact finite sandwich and a factor in a volume bound.
use_when: A large remainder injects into just one character of another filtered space.
kind: comparison
field: Normalized volumes of singularities
status: proved
checked: Reader rederived the finite injections, the minimization and the supremum closure. The singular slice and discrepancy comparison are separate geometric inputs.
source: §7, character contributions and optimization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/07-bootstrap.tex#L267-L441) | §7, supremum https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/07-bootstrap.tex#L442-L485)
found: 2026-12-26
---

## Statement

PROVED · Let a cyclic group of order \(h\) act on a complex local domain \(R\) preserving a centered real valuation \(u\). Write \(\mathfrak a_t=\{f:u(f)\ge t\}\), with finite colength \(L(t)\) for \(t>0\), zero colength for \(t\le0\). Suppose \(0\ne\lambda\in R\) has character \(-1\bmod h\) and value \(\ell>0\). Write \(L_\chi\) for the dimension in character \(\chi\), and \(H=(h-1)\ell\). Then
\[
L(t-H)\le hL_\chi(t)\le L(t+H).
\]
If \(L(t)\sim\sigma t^n/n!\), the leading coefficient for each character is \(1/h\) of the total.

PROVED · Suppose \(n>1\), and a second filtered space \(S\) has finite-codimension cuts \(F^p\) and \(\mathfrak b_k\) with
\(\dim S/F^p\sim p^n/n!\) and \(\dim S/\mathfrak b_k\sim V k^n/n!\).
If \(F^p/(F^p\cap\mathfrak b_k)\) injects into one character of \(R/\mathfrak a_{k-p\ell}\) for \(0<p\ell<k\), then
\[
 V\le\min_{0\le x\le1}\bigl[(x/\ell)^n+(\sigma/h)(1-x)^n\bigr]
 =(\ell^{n/(n-1)}+(h/\sigma)^{1/(n-1)})^{1-n}.
\]

## Why it works

CHECKED · Multiplication by \(\lambda^j\) raises valuation by exactly \(j\ell\) and changes character by \(-j\). For each source choose \(0\le j<h\) reaching the target and compare dimensions separately, then sum. Reverse the roles for the opposite inequality. Split the second quotient at \(p=\lfloor kx/\ell\rfloor\) and differentiate the convex expression. In the paper division by the Rees parameter to the \(p\)-th power puts the entire remainder in character \(p\).

PROVED · Write \(N=n-1\). Hölder bounds \(((N\ell+A')/n)^n V\) by \((N/n)^n+(A'/n)^n\sigma/h\) for \(A'>0\). The second term is a singular slice density divided by \(h\ge2\). With \(p_n=2(N/n)^n\), each density above \(p_n\) is thus at most \((p_n+M_n)/2\), where \(M_n\) is the finite supremum in the same dimension. Taking a sequence approaching \(M_n\) closes the estimate without an extremizer.

## Limits

CHECKED · A shift with merely a lower bound on the valuation increase can kill classes. Fixed-\(h\) leading asymptotics do not give a uniform low-energy estimate. The stabilizer here is that on the second filtration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth testing on **excited** center sectors of a spatial torus. A charged map must be injective with a controlled energy shift on the relevant spectral spaces. For a shift \(H\) the heat-trace price over time \(\tau\) is \(e^{\tau H}\). A naive factor \(1/2\) multiplied by this price gives no gain at \(\tau H\ge\log 2\). Equal leading coefficients alone do not even give that starting factor at finite time. Test the vacuum subtraction and the rank of the projected winding-loop map first. The center acts trivially by conjugation on local traces. Only a winding symmetry is a candidate. See the finite-spectrum check in coverage.md.
