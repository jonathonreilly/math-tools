---
name: Rational isotropic padding with visible signed error
does: Complete a rational subisotropic frame exactly and recover a signing bound on its original columns.
use_when: An identity-covariance signing routine may use padding columns to cancel the discrepancy you meant to measure.
kind: construction
field: Matrix discrepancy
status: proved
checked: CHECKED by Codex for arbitrary signs, including the off-diagonal blocks and exact denominator expansion.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-polynomial-time-construction-of-strong-thin-trees-September-23-2026/paper.pdf §5, rational PSD decomposition and checked signing, Appendix A for the signing input
found: 2026-12-26
---

## Statement

**PROVED (padding step).** Given real rational columns \(a_i\) with \(\Sigma=\sum a_i a_i^T\preceq I\), write \(I-\Sigma=VV^T\) with rational columns \(v_j\), \(1\le j\le J\). For any even positive integer \(N\), there is a rational identity frame in \(J\) extra dimensions, containing \((a_i,0)\), with \(JN^2\) added columns of squared norm at most \(2/N^2\). For **any** signs with augmented signed outer-product sum of operator norm \(\le T\), the original signed sum has norm \(\le2T\).

## Why it works

Pivot the residual by rational Schur complements. For each term \(d uu^T,\ d=a/b>0\), expand \(ab=\sum c_k4^k\) in base four and use \(c_k\) copies of \((2^k/b)u\). This avoids irrational square roots. For each \(j\) add \(N^2\) columns \((v_j,\pm e_j)/N\) with half of each built-in sign. Unsigned cross terms vanish. The two added diagonal blocks sum respectively to \(I-\Sigma\) and \(I_J\).

**CHECKED.** After independent output signs \(\sigma_{jk}\) are assigned, the lower block is \(D=\operatorname{diag}_j(N^{-2}\sum_k\sigma_{jk})\) and the upper padding contribution is exactly \(VDV^T\). Since \(\|V\|\le1\) and both principal blocks have norm at most \(T\), subtracting costs at most \(2T\), regardless of the signed mixed block. If \(T\) is rational, test \(TI\pm S\succeq0\) for the augmented signed matrix \(S\) by exact elimination.

## Limits

Size is polynomial in \(N\), not necessarily in \(\log N\). Appendix A adapts the Ezeunala–Jiang method and states a deterministic bound \(40\|\sum H_i^2\|^{1/2}\) for rational Hermitian summands of rank at most one. I checked the conversion and did not verify the full potential descent. Padding needs no specific signing theorem.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** A rational truncation could use this to certify a signed quadrature. First compare the discarded trace mass with the desired error. Small operator discrepancy without a dimension-independent trace estimate cannot give the box defect.
- **ARGUED — Komlós discrepancy problem, untested.** To use an isotropic signing theorem on encoded vectors, test whether the encoding keeps maximum squared column length small and recovers signed vector sums without dimension loss.
