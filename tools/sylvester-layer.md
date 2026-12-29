---
name: Counting spectral leakage through the rank of a boundary term
does: Bound the dimension lost by cutting a band into boxes using a low-rank part of the cutoff commutator and a small norm remainder.
use_when: A boundary layer has few large singular values but the cutoff itself is far from a spectral projection.
kind: counting
field: Wave propagation and spectral approximation
status: proved
checked: Codex checked the Sylvester series and rational rank increment by hand and derived the explicit scale grid here. The Maxwell layer estimate is a separate input.
source: https://doi.org/10.5281/zenodo.25654039 (Supplement S3, pp. 14–16, proof of Theorem S3.2(a), steps 1–4)
found: 2026-12-26
---

## Statement

PROVED mechanism in [the supplement](https://zenodo.org/records/25654039/files/paper-e-supplement.pdf?download=1#page=15). CHECKED explicit constants below. Let \(B\) be bounded self-adjoint on a Hilbert space with spectrum in \([-w,w]\), \(w\ge0\), and \(G\) self-adjoint on a second space. For \(\delta>0\) let \(\Pi\) project onto \(|G|\ge w+\delta\), and \(A=G|_{\operatorname{ran}\Pi}\). Suppose \(C\) is bounded, \(T=\Pi C\) maps into the domain of \(A\) and
\[
 AT-TB=R_1+R_2,\qquad \operatorname{rank}R_1\le\rho,\quad \|R_2\|\le e
\]
with bounded right-hand terms. Write \(j_*=\lceil\log_2((4w+3\delta)/\delta)\rceil\). For every positive integer \(m\), \(T\) has an approximation of rank at most \(m(2j_*+1)\rho\) within
\[
 E=e/\delta+9^{-m}(\|T\|+e/\delta).
\]
If \(\|Cu\|\ge\sqrt p\|u\|\) on a linear space \(X\) and \(E<\sqrt p\), then
\[
 \dim X\le\operatorname{rank}(1-\Pi)+m(2j_*+1)\rho .
\]

## Why it works

CHECKED. Split \(T=T_1+T_2\) via \(T_i=\sum_{k\ge0} A^{-k-1}R_iB^k\). Both series converge, also after multiplication on the left by \(A\), by the spectral margin. The homogeneous equation has only the zero bounded solution by iteration. Thus \(\|T_2\|\le e/\delta\).

For \(f(z)=(az+b)/(cz+d)\) with \(c\ne0\), denominator nonzero on the outer spectrum and numerator nonzero on the inner spectrum,
\[
 T_1-f(A)T_1(1/f)(B)
 =(bc-ad)(cA+d)^{-1}R_1(aB+b)^{-1}.
\]
This costs rank at most \(\rho\) per factor by telescoping. Only the two displayed functions need be defined on their respective spectra.

Set \(h=w+\delta/2,\ g(z)=(h-z)/(h+z)\). The inner interval maps to positive values and the outer rays to negative ones. Both absolute ranges lie within \([2^{-j_*},2^{j_*}]\). Use the linear fractional factors \((g+2^j)/(g-2^j)\) for \(-j_*\le j\le j_*\), after cancellation. Their moduli are at most one outside and at least one inside. For each point a scale within a factor of two gives at most \(1/3\) outside or reciprocal at most \(1/3\) inside. Use \(m\) full passes. The residual norm is at most \(9^{-m}\|T_1\|\). On the kernel of the approximant within \(X\) the projection \((1-\Pi)C\) must be injective, giving the count.

## Limits

PROVED application. For a direct sum of cut boxes and one common source band, multiplying by Lipschitz cutoffs leaves a commutator controlled by restriction to a thin layer. If \(R=AT-TB\) satisfies \(\|Ru\|\le c\|Du\|\) and \(D\) has at most \(\rho\) singular values above \(\eta\) with the remaining operator norm at most \(\eta\), split the domain by these singular vectors and take \(e=c\eta\). This saves a factor of the inverse spectral margin in the rank cost. It still requires a count on the layer and control of the spectral enlargement.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Try the leakage estimate on a fixed physical energy band only after imposing Gauss constraints and removing gauge multiplicities. Test the singular count of the actual boundary commutator as the mesh shrinks. A cost proportional to the number of boundary links, or an operator extending nonlocally through the bulk after projection, blocks this application. Counting alone cannot exclude the last low state.
- Weyl remainder bounds with rough coefficients (2026-12-26). ARGUED. A boundary restriction estimate surviving rough interfaces would let one transfer band counts from smooth subdomains. Check the layer count at the required tolerance before applying the sum over boxes.
