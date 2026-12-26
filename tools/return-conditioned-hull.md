---
name: Return-conditioned convex separation
does: Disprove uniform domination of translate sums using pointwise product averaging.
use_when: One observable must retain a sign at a selected point while translates of a centered observable wash out.
kind: rigidity
field: Homogeneous dynamics
status: proved
checked: CHECKED by hand here, normalization, weak closure and failure without centering.
source: https://arxiv.org/pdf/2612.39934 Key Lemma in §2, Corollary 3.2, §4 and Appendix A
found: 2026-12-26
---

## Statement

**PROVED, abstracted.** Let \(G\) act continuously on the right on locally compact second-countable Hausdorff spaces \(X_i\) with full-support invariant probabilities \(m_i\). Write \(R_g f(y)=f(yg)\). Suppose compactly supported probabilities \(\beta_j\) on \(G\) give
\[
 \int f(yg)\chi(zg)\,d\beta_j(g)\longrightarrow m_1(f)m_2(\chi)
\]
for all \(y,z\), \(f\in C_0(X_1)\cup\{1\}\), \(\chi\in C_c(X_2)\). Assume norm-continuous translation of \(C_0\) functions. For centered \(F_1\in C_0(X_1)\) and nonzero continuous \(F_2\), no finite \(C\) bounds \(\|\sum_j R_{g_j} F_2\|_\infty\) by \(C\|\sum_j R_{g_j} F_1\|_\infty\) for every finite list with repetitions.

## Why it works

**PROVED.** Rotate \(F_2\) by a constant phase so \(\Re F_2>\delta>0\) on a patch \(U\). Pick \(z\), and restrict translates to \(zg\in U\). Repetition gives rational convex weights, so domination keeps the closed convex hull of those translates of \(F_1\) at distance at least \(\delta/C\) from zero.

**CHECKED.** Weight \(\beta_j\) by a nonnegative compactly supported \(\chi(zg)\) inside \(U\) with \(m_2(\chi)=1\), dividing by its actual integral, which tends to one. These averages belong to the hull and vanish pointwise. Their uniform bound gives weak convergence in \(C_0\) by integration against finite measures. A closed convex set is weakly closed. This avoids claiming uniform convergence of the averages. **CITED** Ratner theory in the lattice application, not independently rebuilt.

## Limits

**CHECKED.** With \(F_1=1\) on a compact space, any bounded \(F_2\) admits domination. Pointwise limits in \(C_b\) need not be weak limits on noncompact spaces. A different averaging sequence for each \(y\) also breaks the proof.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested obstruction.** Before comparing boundary translates of two flux sectors, look for a joint group action with product averages. A common invariant distinguishing sectors immediately defeats the premise. Ordinary spacetime translation mixing alone gives no such all-points statement.
