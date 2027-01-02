---
name: One divergence set for a whole pencil of operators
does: Combine incompatible large finite tests into one integrable input giving simultaneous almost-everywhere divergence.
use_when: A reflection switches the sign of alternate tests and all off-diagonal interactions are summably bounded.
kind: counterexample
field: Harmonic analysis
status: proved
checked: Codex checked the order of quantifiers, parity separation and tail estimate by hand. The earlier finite sign construction was not rebuilt.
source: https://arxiv.org/pdf/2612.36484v1 §§9–10 pp. 15–19, (9.5)–(9.6) and (10.1)–(10.5)
found: 2026-12-28
---

## Statement

PROVED mechanism, stated as a sufficient implication. On a sigma-finite measured space take two linear outputs \(A_t,B_t\), tested in \(L^2(I_i,dt/t)\) on positive time windows with \(\sup I_i\to0\). Choose independent random input pieces \(g_i\) and positive summable weights \(w_i\) with \(\sum_i w_i\mathbb E\|g_i\|_1<\infty\). Assume joint measurability, and that almost surely, for almost every \(x\), both outputs on the partial sums converge pointwise for almost every \(t\) to the outputs on \(f=\sum_i w_i g_i\). Suppose for each \(x\) off a null set and all sufficiently large \(i\)

- for \(j\ne i\) both outputs of \(g_j\) on \(I_i\) have norm \(\le1\) for all phases,
- on an event depending only on the \(i\)-th phase with probability \(\ge p>0\), there is a common profile \(Y_i\) of norm \(\ge M_i\) with \(A g_i,B g_i\) within norm one of \(Y_i,(-1)^iY_i\) respectively on that window, and \(w_iM_i\to\infty\).

Then some \(f\in L^1\) gives infinite square integral on every \((0,a)\), \(a>0\), for every nonzero real \(\alpha A+\beta B\) on the **same** full-measure set.

## Why it works

CHECKED apply independent Borel–Cantelli separately to even and odd indices at fixed \(x\), then Tonelli on a countable exhaustion. Fix the phases before choosing coefficients. Normalize \(|\alpha|+|\beta|=1\), so one of \(|\alpha\pm\beta|\) is one. On successes of that parity the weighted main profile has norm at least \(w_iM_i\). Fatou applied to the difference from that profile bounds all errors by \(\sum w_j\). The paper obtains the cross bounds by first choosing dilations, using mean-zero cancellation at short times and multiplier decay at high frequencies, before any random phases.

## Limits

Large norm for each kernel separately would allow cancellation. A common main profile with controlled sign and convergence on a common set are essential. Constants other than one are harmless if their weighted errors stay uniformly bounded.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Different cutoff measures do not come with the independent phases or a common integrable input assumed here.
