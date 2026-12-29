---
name: Adaptive risk from a late exterior reveal
does: Lower-bound posterior variance at every expected query budget by choosing the block susceptibility after fixing the budget.
use_when: A query tree can concentrate on atypical blocks but pinning cannot increase a one-site response beyond a known profile.
kind: bound
field: Statistical mechanics and sequential estimation
status: proved
checked: Codex checked the leaf conditioning, scale selection and endpoint estimates by hand. The Ising influence theorem is imported.
source: https://doi.org/10.5281/zenodo.25646436 §§4, 6–7, pp. 5, 7–9, Theorems 4.1 and 7.1
found: 2026-12-26
---

## Statement

PROVED, phrased with sufficient uniform inputs. Let \(M\) sum \(N\ge2\) binary spins taking values \(\pm1\). An independent random seed and past answers decide each queried coordinate and when to stop. The transcript \(H\) includes seed and stopping time \(\tau\). Set \(a=\operatorname{Var}M/N^2\), \(Na\gtrsim1\). Assume constants below are independent of the size.

* At each scale there are fixed disjoint blocks. Given all exterior data \(O\) (including the complement), the blocks are independent, \(E\operatorname{Var}(M\mid O)\ge cN\chi\), and after any pins in a block the two answers at a new site change its conditional mean sum by at most \(C\chi\). Outside the blocks the spins are known given \(O\).
* The available positive \(\chi\)'s start at order one, end at order \(Na\), and each upward step has bounded ratio. At the smallest scale use a fixed upper bound for \(\chi\).
* In any subset one can select a fixed fraction of its sites which, given all remaining spins and any exterior, are independent with individual variances at least \(c_*>0\).

Then for \(0\le m\le N\),
\[
 \inf_{E\tau\le m}\frac{E\operatorname{Var}(M\mid H)}{N^2 a}
 \asymp\frac{1-m/N}{1+ma}.
\]
In a zero-field ferromagnetic Ising graph, even without blocks, the explained fraction is at most \(E\sum_{k\le\tau}(\sum_j E\sigma_{I_k}\sigma_j)^2/\operatorname{Var}M\), for queried sites \(I_k\). This last inequality uses CITED hard-pin influence comparison and ferromagnetic monotonicity.

## Why it works

CHECKED. Give the estimator \(O\) after the queries. Its expected posterior variance can only decrease. Analyze that same tree conditional on \(O\). With the seed fixed, a leaf imposes exactly its pins. Other blocks do not change their conditional means upon a reveal. A binary innovation has variance \(p(1-p)\) times the squared jump, at most \(C^2\chi^2/4\). Orthogonality leaves at least \(cN\chi-C^2m\chi^2/4\) in expectation. For Ising the jump is at most twice the zero-field row sum, giving the separate explained-fraction bound.

For \(m\le c_0N\) take the scale just before first exceeding \(\epsilon N/(m\vee1)\), or the last if none exceeds it. Choose \(\epsilon\) small then \(c_0\) smaller. This retains order \(N\min(Na,N/(m\vee1))\), with bounded small sizes handled below. At every leaf, reveal everything but the independent fraction of the unread sites, leaving order at least \(N-m\) after averaging. This suffices for \(m\ge c_0N\).

For the reverse bound, sample \(t\) distinct sites uniformly. Their mean times \(N\) has mean-square error at most \(N^2(N-t)/(t(N-1))\) for \(t\ge1\). Combine with the prior variance and randomize between adjacent integers. For \(ta\le1\), use the prior only when \(t\le N/2\), and the sampling bound for \(t>N/2\) using \(Na\gtrsim1\).

## Limits

No uniform jump bound follows from small unconditional influence alone. Revealing the exterior to a different algorithm could change its expected cost. I did not reprove the critical exponents or the spatial estimates used to supply the block assumptions.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct gap use. This could obstruct recovery of an extensive observable from a few local binary tests. First check for a conditional jump bound under arbitrary pinned answers. There is no ferromagnetic row comparison supplied for holonomies.
- Sparse reconstruction for critical spin systems (2026-12-26) ARGUED. Try the same scale rule for a non-Ising field. Conditional block variance much smaller than \(N\chi\) would defeat the lower bound.
