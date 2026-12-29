---
name: Recovering cube edges from weighted degree projections
does: Turn polynomial sign changes into a binomial transport cost independent of the conditioning of the weight.
use_when: A low-degree sign multiplier becomes orthogonal to all low degrees after a parity twist.
kind: bound
field: Boolean analysis
status: proved
checked: CHECKED by Codex — verified the commutator phase, distance sum, ordered-edge factor and reflected marginals. Learning estimates were not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Average-Sensitivity-of-Polynomial-Threshold-Functions-September-25-2026/main.pdf §§3–5, edge recovery lemma and proof of the main theorem
found: 2026-12-26
---

## Statement

**PROVED.** On \(\Omega=\{-1,1\}^n,\ n\ge1,\ N=2^n\), use counting measure. Let \(V_k\) be the span of square-free monomials of degree at most \(k\), \(V_{-1}=0\). For any strictly positive function \(w\) put
\[
 K_k=\sqrt w V_k,\quad P_k=\operatorname{proj}_{K_k\ominus K_{k-1}},\qquad M=\sum_{k=0}^n(k-n/2)P_k .
\]
If \(H\) multiplies by signs \(h\), the number of **ordered** neighboring pairs on which \(h\) agrees is at most \(2\|MH+HM\|_{\rm HS}^2\). In particular for a real polynomial \(p\) of degree at most \(d\), with sign at zero positive, the mean number of single-bit flips changing its sign under uniform input is at most \(8d\sqrt n\).

## Why it works

**CHECKED.** Ranks are \(\binom nk\), hence \(\|M\|_{\rm HS}^2=nN/4\). Multiplication \(Z_i\) by bit \(i\) moves grades by at most one, by degree and self-adjointness. With \(J,W\) acting on grade \(k\) by \((-1)^k,i^k\), respectively,
\[
 i[M,Z_i]=W(Z_i-JZ_iJ)W^*/2 .
\]
Thus the commutator is a contraction and any off-diagonal \(|M_{xy}|\le1/2\) by choosing a differing bit. Sum squared entries over bits to get \(\sum_{xy}\rho(x,y)|M_{xy}|^2\le nN/4\) for Hamming distance \(\rho\). Subtract the total energy. Energy beyond distance one is at most diagonal energy \(A\). The nonnegative deficits \(1/4-|M_{xy}|^2\) on edges therefore total at most \(2A\). If agreeing edges carry energy \(B\), their count is at most \(4(B+2A)\), while the anticommutator pays at least \(4(A+B)\).

Add a tiny positive constant to \(p\) preserving signs and removing zeros, take \(w=|p|\) and \(h=(\prod_i x_i)\operatorname{sgn} p\). Agreement now counts sign changes. The product \(wh\) has minimum Fourier degree \(n-d\), so \(P_s H P_r=0\) for \(s+r<n-d\). The masses \(\|P_sHP_r\|_{\rm HS}^2/N\) have two binomial \((n,1/2)\) marginals by unitarity. For \(U=s,V=n-r\), one has \(V-U\le d\). The normalized squared anticommutator is exactly \(\mathbb E(U-V)^2\), at most \(4d\sqrt n\) by the [one-sided lemma](stationary-jumps.md).

## Limits

The weight deforms the grading. The resulting edge count still uses **uniform** measure. Zero weights can drop ranks. The estimate can exceed the elementary bound \(n\), and loses distributional information about where edges lie.

## Tried on

- **ARGUED — SU(2) center signs (2026-12-26), failed as a direct transfer.** Condition on link representatives modulo the center. Bit flips then have a plaquette-dependent Gibbs law. Even a single tilted plaquette gives unequal parity probabilities for nonzero tilt. Replacing the counting measure by that law in the recovered edge count is unsupported.
- **ARGUED — Sharp Gotsman–Linial type bounds (2026-12-26), open as a refinement.** Test the two separate losses, far energy and transport, on symmetric thresholds before seeking a sharp leading constant.
