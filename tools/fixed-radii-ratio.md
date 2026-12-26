---
name: Microscopic amplitudes from fixed intermediate radii
does: A mesoscopic formula and a relatively accurate coupling give a nonzero microscopic constant without estimating the inner probability ratio.
use_when: An exponent is known but the normalization might oscillate or carry a slowly varying factor.
kind: multiscale
field: Random interface occupation measures
status: proved
checked: Codex, checked the error inequalities and all-integer convergence by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/natural-occupation-measures-critical-square-lattice-fk-interfaces.pdf §7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/build/sections/07-calibration.tex#L122
found: 2026-12-22
---

## Statement

**PROVED** (comparison step). For each large integer \(n\), choose the same intermediate probes \(r,R\) for every integer \(n\le N\le2n\). Suppose a fixed microscopic observable \(C_e(N)\) and a reference \(C_r(N)\) satisfy
\[
 C_i(N)=Z_N p_i(N)y_i(N),\quad
 p_i(N)=p_i^0(1+O(n^{-a})),\quad
 C_r(N)=M_n N^\gamma(1+O(n^{-a})).
\]
Here \(Z_N,p_i^0>0\), \(M_n\ne0\), \(p_i^0,M_n\) are constant on the comparison interval, \(a>0\), and errors are uniform. The \(y_i\) may be complex, with \(|y_e-y_r|\le C n^{-b}\) and \(|y_r|\ge c n^{-d}\), \(b>d\ge0\). Then for \(\eta=\min(a,b-d)\),
\(C_e(N)=M N^\gamma(1+O(N^{-\eta}))\) with one \(M\ne0\).

## Why it works

**CHECKED.** Divide \(C_e/C_r\) before comparing scales. Its only unknown leading factor \(p_e^0/p_r^0\) cancels between \(n\) and \(N\). Thus \(A_N=N^{-\gamma}C_e(N)\) has \(A_N/A_n=1+O(n^{-\eta})\). The dyadic product has a summable logarithm and nonzero tail limit. The full interval estimate controls every intervening integer.

**PROVED** in the source with \(r\asymp n^{1-\xi},R\asymp n^{1-\beta\xi}\). A charge making a single-core enclosing loop have weight zero enforces two arms. Tilt only positive distant patches and leave the signed factor in the conditional expectation. Its lower bound costs \(n^{-[\beta x+\delta(1-\beta)]\xi}\), whereas coupling gives \(n^{-c_1(1-\beta)\xi}\). For \(x,c_1>0\), choosing \(\beta\) and then \(\delta\) small gives the strict margin.

## Limits

Dyadic ratios alone allow a periodic function of \(\log_2 N\). Additive mesoscopic convergence is insufficient near a zero. The comparison does not compute \(M\). I did not check nonvanishing of the special charges or the final second-moment replacement of edge counts by disks.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Compare a local and a thickened defect against the same intermediate collar on a fixed-coupling interval of sizes. Check first that the exterior comparison error beats the lower bound on the signed mean. A stable nonzero amplitude still needs calibration to reach \(1/100\), and changing the bare coupling can destroy the shared ratio.
- **ARGUED · Natural length of self-avoiding walk (2026-12-22), untested.** Compare one edge with an annular visit using the same radii throughout a doubling interval. Failure of conditional exterior mixing is the first test.
