---
name: Padé fitting normalized at the evaluation point
does: Recover one value beyond the Taylor disk without dividing by a small fitted denominator or locating the poles individually.
use_when: The Taylor data have tiny absolute error and a pole-clearing polynomial of controlled size exists but is unknown.
kind: computation-to-proof
field: Approximation theory
status: proved
checked: Codex checked the comparison polynomial, coefficient bounds and tail exponents. The arithmetic count bound, bit complexity and adaptive schedule are not verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L24630-L24700 (Synthetic IV, §50, rational fits with a moving Taylor center)
found: 2026-12-27
---

## Statement

**PROVED** as a step of the Euler data algorithm. **CHECKED** analytic formulation. Let \(f\) be meromorphic near \(|v|\le2\), regular at zero and at the query \(|v_0|\le1/4\). Given \(N\) sufficiently large, assume an unknown polynomial \(t\) of degree at most \(N\), \(t(v_0)=1\), makes \(h=tf\) holomorphic there with \(\|t\|_{\infty,2},\|h\|_{\infty,2}\le2^{N/100}\) (disk suprema). Let \(\widehat f\) contain the coefficients through \(N\), each accurate to \(2^{-31N}\) absolutely. Write \([\,]_N\) for Taylor truncation. Among polynomials \(p,q\) of degrees \(\le N\) with \(q(v_0)=1\), minimize
\[
 \|p\|_2^2+\|q\|_2^2+2^{16N}\|[p-q\widehat f]_N\|_2^2
\]
in Euclidean coefficient norm. Then \(|p(v_0)-f(v_0)|=O(2^{-N})\), with absolute implied constant.

## Why it works

**CHECKED.** The strictly convex problem has a unique solution. Compare with \(q=t,\ p=[h]_N\). The residual there is only truncated data noise times \(t\), whose coefficient norm is bounded by Cauchy's estimate. Absorbing polynomial factors in \(N\), both minimizing norms are at most \(2^{N/20}\), and the residual at most \(2^{-7N}\). Replacing the data by the true germ and multiplying by \(t\) gives coefficients of \(tp-qh\) through \(N\) bounded by \(2^{-6N}\). Its unit-disk maximum is at most \(2^{N/10}\). Thus at \(v_0\) the tail is \(O(2^{N/10}4^{-N})\). Both denominators there equal one.

**PROVED** the paper moves the center to \(H\) far inside absolute convergence, \(z=H+16Hv\), and uses a fresh solve for each query. The comparison polynomial is the product of normalized linear factors at poles within \(48H\). Dyadic shells control its log size when the pole count grows like \(O(H^\sigma)\) and \(H^\sigma\) is a sufficiently small multiple of \(N\).

## Limits

The comparison bound encodes pole count, separation from the query and remainder growth. Absolute errors matter even if coefficients grow exponentially. The proof gives no stopping test without explicit bounds. **CITED** the application needs IV's global logarithmic derivative and pole estimates built on Synthetic II–III and the elliptic companion. The analytic lemma is independent of them.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), priority test, open.** Fit the logarithmic derivative of the partition ratio, after exact bulk cancellation, from a regime with rigorous coefficient bounds. Check the uncanceled Fisher zeros and size of the clearing product on the entire rescaled disk as cutoff grows. A pole count proportional to lattice volume with no compensating estimate defeats a fixed budget. Fit values alone do not certify continuation.
- **ARGUED · Hasse–Weil continuation, open.** Use as a quantitative reconstruction lemma only on a domain where meromorphy has already been established.
