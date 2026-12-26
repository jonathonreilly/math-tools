---
name: Bessel bounds for inputs varying with depth
does: Promotes a fixed-input Bessel bound to monotone reads of bounded-variation inputs with a logarithmic cost in the column budget.
use_when: Adjoints have persistent local expansions on refining partitions but a different input is used at each round.
kind: multiscale
field: Harmonic analysis
status: proved
checked: Codex by hand, whole-row stopping, D to the fifth power, binary prefixes and block summation
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-convergence-of-triple-ergodic-averages-for-mixing-transformations-October-4-2026/pointwise-triple-ergodic-averages-mixing-transformations.pdf §4.1–4.3, maximal and depth-varying row lemmas
found: 2026-12-22
---

## Statement

**PROVED.** Let \(R\) be a finite dyadic interval, \(\mathcal H=\mathcal H_0\oplus\ell^2(V)\) with \(V\) finite. Label \(v\) has birth interval \(J_v\subseteq R\) dyadic and a strongly measurable column \(\Phi_v(y)=(\phi_v(y),\gamma_v e_v)\) there. For \(D\ge2\), suppose \(\|\Phi_v\|_\infty\le D,\ |\gamma_v|\ge D^{-1}\), and \(\sum_v\mathbf1_{J_v}\le D\) almost everywhere. Use the same columns on descendants.

In rounds \(n=1,\ldots,N\), take finite dyadic partitions \(\pi_n,\sigma_n\) with \(\sigma_n\) refining \(\pi_n\) and \(\pi_{n+1}\) refining \(\sigma_n\). Each of finitely many indexed bounded linear maps \(A_\nu:L^2(R;\mathcal H)\to Y_\nu\) to Hilbert spaces occurs in one round \(n(\nu)\). It reads just one cell of \(\pi_n\). On every \(K\in\sigma_n\), \(A_\nu^*c\) for each \(c\) is a constant-coefficient combination of the \(\Phi_v\) with \(K\subseteq J_v\). Assume
\(\sum_\nu\|A_\nu z\|^2\le B^2\|z\|_2^2\) for every common input \(z\).

Let \(F_s:R\to\mathcal H\) be strongly measurable over a finite integer interval partitioned into \(W\) fixed consecutive nonempty blocks. On each block \(I\) require almost everywhere
\[
 \max_{s\in I}\|F_s(y)\|+\sum_{s,s+1\in I}\|F_{s+1}(y)-F_s(y)\|\le W^{-1/2}.
\]
Read one common \(s_n\) per round, nondecreasing. Then
\[
 \left(\sum_\nu\|A_\nu F_{s_{n(\nu)}}\|^2\right)^{1/2}
 \le C_D B |R|^{1/2},\qquad
 C_D=\tfrac83\sqrt{9+(1+\lceil5\log_2 D\rceil)^2}\le\tfrac{40}3\log_2(2D).
\]

## Why it works

**CHECKED.** On a cell the pointwise norm of a combination lies between \(D^{-1}\|a\|_2\) (private coordinates) and \(D^{3/2}\|a\|_2\) (path count). For tests \(c_\nu\) on a consecutive round range with \(E=\sum\|c_\nu\|^2\), bound the maximal norm \(M\) of prefixes of \(\sum A_\nu^*c_\nu\).

For each level \(\lambda>0\) accumulate coefficients until their norm exceeds \(\tau=\lambda/(4D^{3/2})\), then close that group and reset. Stop after \(T=2^{\lceil5\log_2D\rceil}\) groups. Assign each **whole** row using the state on its support *before* updating on finer cells. Refinement ensures a single decision there. Hence any union of groups still satisfies the adjoint bound with only its own test energy.

The set reaching \(T\) has measure at most \(B^2E/(TD^{-2}\tau^2)=16D^5 B^2 E/(T\lambda^2)\). Else the unfinished remainder costs \(\lambda/4\). A prefix of completed groups uses at most one binary interval per size. The maximal prefix has \(L^2\) norm at most \((1+\log_2T)B\sqrt E\) by summing the square-function bounds over sizes. Chebyshev at \(3\lambda/4\) gives \(|\{M>\lambda\}|\le C_D^2B^2E/(4\lambda^2)\). Integrating against the cap \(|R|\) gives \(\|M\|_1\le C_D B\sqrt{|R|E}\). Pointwise Abel summation on each block charges \(W^{-1/2}M\). Cauchy–Schwarz over blocks and duality finish.

## Limits

**PROVED.** The rows can be chosen from the data if subsequently held fixed for the common-input inequality. The path bound counts dormant labels too. **CHECKED.** Replacing entire rows by pieces on which a stop occurred loses the adjoint subset bound. The logarithm still diverges if the column budget grows with the cutoff. **CITED.** The paper's later application imports the trilinear Hilbert transform analysis from another manuscript. I did not check that entire application.

## Tried on

- **CHECKED • Yang–Mills (2026-12-22, partial transfer).** For nested conditional-expectation increments the adjoint prefixes are martingales. Wilson test §5 adapts the blockwise Abel step with maximal constant two and no column budget. **ARGUED.** Test representatives obtained by integrating out finer links. A large coarse increment or accumulated variation defeats the proposed \(1/40\) budget. The dynamical bounds remain open. General rows beyond martingale increments would still need the persistent expansions and bounded column count.
- **ARGUED • Pointwise averages of four general functions (2026-12-22, open beyond the paper's mixing setting).** A maximizing scale within each fixed block is a single prefix. Its indicator divided by \(2\sqrt W\) meets the variation budget. Check the local rows for the longer multilinear form first.
