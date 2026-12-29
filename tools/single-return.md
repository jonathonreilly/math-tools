---
name: One stress return with a bound on earlier scales
does: Test a whole-phase gap from a positive stress return by paying a logarithmic penalty for earlier readings.
use_when: A compact real-time charge test is available but observations are Euclidean and high-energy tails are unresolved.
kind: decay-and-gaps
field: Spectral analysis
status: conditional
checked: Codex checked the positive-kernel comparison and adaptive split by hand and derived the version without a shell law.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 68–77, (W1)–(W3), especially pp. 70–71 and 76–77)
found: 2026-12-26
---

## Statement

PROVED conditional on the charge lower bound. Work in one relativistic vacuum phase with unique zero-energy state, forward cone and symmetric conserved centered stress with positive tempered vacuum spectral matrix. Write \(m\) for the spectral infimum off the vacuum. Require for every \(L>0\) and smooth probability density \(f\) supported in \(|x^0|+|\mathbf x|<L/128\)
\[
 m<1/(2L)\ \Longrightarrow\ \|T_{00}(f)\Omega\|\ge c_0L^{-4}
\]
with one \(c_0>0\). Let \(P_{00}\) be the positive energy Laplace transform for the density and \(P\) the sum for the three mixed components. The latter uses the reflection sign, i.e. minus the connected Euclidean correlators with identical orientation. For \(L_n=L_0 2^n,\ L_0>0\), set \(X_n=L_n^8P(L_n)\), \(M_n=\max(1,X_0,\ldots,X_n)\) for \(n\ge0\). If \(s^6 P_{00}(s)\) is nonincreasing, then
\[
 m>0\iff\liminf_{n\to\infty}X_n(1+\log M_n)^2=0 .
\]
CHECKED extension. Without the last monotonicity assumption the equivalence holds with exponent **8**, using only monotonicity of \(P_{00}\).

## Why it works

CHECKED. Conservation gives \(E T_{00}=\pm p_iT_{0i}\) on the vacuum spectral fibers (sum over \(i\)). Positivity and the cone give \(P_{00}\le P\), with no atom at the origin. Convolve uniforms of radii \(1/(256j^2),\ j\ge1\), in time and scale by \(L\). The radii leave room for a compact spatial probability. With \(b=\log2/\sqrt{512}\), at least \(\lfloor\sqrt{x/512}\rfloor\) sinc factors at \(x=LE\) have modulus at most one half, hence the profile is smooth and the squared modulus is at most \(4e^{-2b\sqrt x}\). This exponential is the Laplace transform of \(V\) with density \(bv^{-3/2}e^{-b^2/v}/\sqrt\pi\) on \(v>0\), by Gaussian integration. Round \(V\) down to the largest \(2^{-j}\le V,\ j\ge0\), with probabilities \(w_j\). The transform increases. Thus for \(m<1/(2L)\)
\[
 c_0^2/4\le\sum_{j\ge0}w_j L^8P_{00}(L2^{-j}).
\]

Apply this at \(L=L_{n+l}\). Put \(h=6\) under the extra assumption and \(h=0\) otherwise. Terms \(j\le l\) cost at most \(2^{(8-h)l}X_n\sum_j2^{hj}w_j\). For \(j>l\), \(w_j\le e^{-\sigma2^j}\), \(\sigma=b^2/2\), by the Gaussian tail. Temperedness gives \(X_{-i}\le C2^{pi}\) for some \(p,C\ge0\). Thus the remainder is bounded by
\[
 (M_n+C)e^{-\sigma2^l}\sum_{j\ge1}2^{(8+p)j} e^{-\sigma2^j/2}.
\]
Choose the least \(l\ge0\) making this at most \(c_0^2/8\). Then \(2^l=O(1+\log M_n)\), proving the reverse implication. A positive gap gives exponential decay, hence the forward implication.

## Limits

PROVED. The extra assumption follows if \(P_{00}(s)\) is a positive mixture of \(\int_{\sqrt u}^\infty e^{-sE}(E^2-u)^{5/2}dE\) for \(u\ge0\), by substitution. It does not follow from Laplace positivity alone. The source also gives the equivalent vanishing lower logarithmic average of \(t^8P(t)\) (p. 75). These tests start after the continuum limit.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worth testing if the charge bound can be obtained in the chosen full-field phase. A scale-invariant control \(P(t)=C t^{-8}\) with \(C>0\) fails the smallness condition exactly. Check the mixed reflection sign, stress normalization and field identification before estimating the large-distance tail. No small return was proved.
