---
name: Comparing regularizations at a common finer ball
does: Turn energy stability on special evaluation points into uniform convergence and a Hölder exponent on the whole space.
use_when: Two-sided smoothing bounds use different radii and the norm of evaluating at a point grows with resolution.
kind: multiscale
field: Nonarchimedean pluripotential theory
status: proved
checked: CHECKED by hand here, the common-scale comparison, summation and strict loss in exponent.
source: https://arxiv.org/pdf/2612.39903 §3.2, Lemmas 3.2.2–3.2.5, especially pp. 49–51
found: 2026-12-26
---

## Statement

**PROVED, abstracted from Lemma 3.2.5.** Let \(X\) be a compact metric space with dense \(D\), \(q>1\), integer \(m\ge1\), \(\alpha>0\), \(0<\gamma\le1\). For every large integer \(s\) let \(\xi_s:D\to T_s\subset X\) be constant on pairs at distance \(\le q^{-s}\). Suppose bounded continuous functions \(a_j,b_j\) satisfy for large \(j\), all \(s\ge mj\), and \(x\in D\)
\[
 b_j(\xi_s x)\le a_j(x)\le a_j(\xi_s x).
\]
For a nonnegative defect \(G\), suppose \(G(a_j),G(b_j)\le Cq^{-\alpha j}\), and for any two functions in these sequences with defects at most \(\eta\le1\),
\(\sup_{T_s}|f-g|\le C\eta^\gamma s^{1-\gamma}\) for every sufficiently large \(s\), uniformly.
Then \(a_j\) converge uniformly with tail \(O(j^{1-\gamma}q^{-\alpha\gamma j})\). The limit is Hölder for each \(0<\beta<\alpha\gamma/m\).

## Why it works

**PROVED.** In the application \(b_j\) nearly minimizes an energy. Regularization traps \(a_j\) between suprema of \(b_j\) over balls at levels \(mj\) and \(j\). Gauss points realize the suprema. An obstacle comparison and integration by parts keep the defect small. **CITED** Boucksom–Jonsson energy estimates used for the comparisons on \(T_s\).

**CHECKED.** Take \(s=m(j+1)\). Bound \(a_{j+1}(x)-a_j(x)\) above by \((a_{j+1}-b_j)(\xi_s x)\), and reverse the indices for the lower bound. The same estimate for \(a_j(x)-a_j(y)\) uses the shared point. Sum the geometric tail with its polynomial weight. For \(q^{-m(j+2)}<d(x,y)\le q^{-m(j+1)}\) the strict exponent slack absorbs that weight. Extend by density.

## Limits

**ARGUED.** Without normalization, additive constants can defeat the energy estimate. For a general defect sequence \(\epsilon_j\downarrow0\) this proof needs summability of \(j^{1-\gamma}\epsilon_j^\gamma\). I did not audit arithmetic descent, resolution assumptions or the construction of the regularizer.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Try two successive smoothing scales for a normalized boundary free energy. First check whether one representative can realize both required inequalities throughout a coarse fiber. Distinct maximizers for opposite boundary sources would defeat a common supremum construction. A per-site error must still beat volume growth or cancel in the pressure difference.
