---
name: Finite Poisson weights for continuation across a logarithmic endpoint
does: Equates analytic continuation past a tangent disk with exponentially accurate asymptotics of explicit finite weighted sums.
use_when: Coefficients can be computed in the region of absolute convergence but the requested value is outside it and might contain a logarithm.
kind: computation-to-proof
field: Analytic number theory
status: proved
checked: CHECKED by hand here, including the truncation exponent, consecutive difference and sign of the square correction. Zero-free regions are external inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L14435-L14570 (§23, Taylor polynomials of a Dirichlet series and the prime-square correction)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(D(z)=\sum_{u>0}c_u e^{-uz}\) converge absolutely for \(\Re z>1/2\), with finitely many exponents in each bounded interval. Fix real \(a\ge1\), complex \(r,C\), \(F_n(t)=e^{-t}\sum_{j=0}^n t^j/j!\), \(H_n=\sum_{j=1}^n1/j\). The following are equivalent.

1. The germ \(D(z)+r\log z\), real branch of the logarithm at \(a\), extends holomorphically to a neighborhood of \(|z-a|\le a\) and has value \(C\) at zero.
2. For some \(\delta>0\), as integers \(n\to\infty\),
\[
 \sum_{au\le8n}c_u F_n(au)=r(H_n-\log a)+C+O(e^{-\delta n}).
\]

For an unbounded set of centers with the same \(r,C\) this gives a single extension through \(\Re z>0\) and across zero. Conversely that extension gives the estimate for every center, with rates allowed to depend on \(a\).

## Why it works

**CHECKED.** Without truncation the sum is exactly the degree-\(n\) Taylor polynomial of \(D\) centered at \(a\), evaluated at zero. The log polynomial contributes \(r(\log a-H_n)\). Bound \(F_n(t)\le4^n e^{-3t/4}\) by extracting \(4^n\) from the partial exponential series. For \(au>8n\), \(3au/4\ge0.55u+1.6n\). Thus the omitted part costs at most
\[
 (4e^{-1.6})^n\sum |c_u|e^{-0.55u}.
\]
Cauchy's estimate gives the forward result. Conversely, subtract the unrestricted estimates for \(n,n-1\). Each Taylor coefficient times \((-a)^n\) is exponentially small, giving radius strictly larger than \(a\). Disks agree by overlap near 1 and \(2a\Re z>|z|^2\) eventually holds on the open half-plane.

**PROVED / CITED, example.** Let \(d_p\) be the number of smooth rational points on the reduced minimal elliptic cubic divided by \(p\), \(D=\sum_p\log d_p\,p^{-z}\). Write the inverse local factor at \(1+z\) as \(\prod_i(1-\alpha_{p,i}p^{-z})\), and \(B(z)=\sum_p\sum_i\alpha_{p,i}^2 p^{-z}\). The first powers cancel in \(D+\log L(E,1+z)\), powers at least three give a holomorphic remainder vanishing at zero, and the square leaves \(-[B(z)-B(2z)]/2\). Since \(B(z)-\log z\) is regular there, this contributes \(+\log(2)/2\). Hence \(C=\log(\sqrt2/L_*)\) for positive leading coefficient \(L_*\) at order \(r\). This application uses the symmetric-square input [H], zeta zero information [ERH] and elliptic zero control. The equivalence itself needs none of these.

## Limits

**CHECKED.** Finitely many good sums, a power-law error or estimates only for sparse \(n\) do not supply the consecutive exponential control. A pole or unremoved zero anywhere in the closed disk obstructs a log comparison. The conclusion concerns continuation of the germ, not ordinary convergence at zero.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), direct all-centers route fails in general.** Expand the logarithm of a ground-normalized trace about long time and aim at a shorter positive time after a shift and rescaling. Check the disk first. Even \(1+m e^{-uz}\) for \(m>1,u>0\) has zeros of real part \(\log(m)/u\). Traces from different spatial boxes would have to cancel such singularities with exact multiplicities or use a smaller chart. Absolute convergence and a cutoff-uniform rate remain separate obligations.
- **ARGUED · Riemann hypothesis (2026-12-27), untested as a proof.** Use the prime-power expansion of \(\log\zeta(1/2+z)\) after removing its known pole contribution and accounting for the explicit correction separately. The needed exponential estimates for unbounded centers would exclude zeros on the open right of the critical line. The test does not itself give those estimates.
