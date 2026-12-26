---
name: Moment batches for two competing tail requirements
does: Builds a deterministic list of thresholds with many moderate chances and summably few large exceedances from moments alone.
use_when: All positive integer moments exist but there is no usable tail asymptotic.
kind: construction
field: Random fractals and probability
status: proved
checked: Codex checked truncation, rounding, repetitions, the conditional failure product and envelope by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-exact-Hausdorff-gauge-for-SLE-September-25-2026/An-exact-Hausdorff-gauge-for-SLE-September-25-2026.pdf §6, finite lists, admissibility and batch probabilities, §§7–8 for use
found: 2026-12-22
---

## Statement

**PROVED.** Let $0\le L_j\uparrow L$ almost surely with $0<m_n=EL^n<\infty$ for every integer $n\ge1$. Choose $\ell_n$ with $E L_{\ell_n}^n>3m_n/4$. Repeat $A_k=2^k$, $k\in\mathbb Z$, exactly
\[
 N_{nk}=1_{\{A_k\le4m_{n+1}/m_n\}}\left\lfloor4^n A_k^n/m_n\right\rfloor
\]
times. Each list is finite. For $n\ge3$,
\[
 \sum_k N_{nk}P(L_{\ell_n}\ge A_k)\ge2^n/8,\qquad
 \sum_k N_{nk}P(L\ge16 A_k)\le4^{-n}/(1-2^{-n}).
\]
Append the single threshold $n$ to each list. The large exceedance probabilities remain summable over all entries. For $0<d<2$, assign each threshold $b_{ni}$ any radius $0<r_{ni}\le e^{-n^2}$. Then
\[
 h(r)=\inf_{n,i} b_{ni} r_{ni}^d\max\{1,(r/r_{ni})^2\},\quad h(0)=0
\]
is positive off zero, continuous, nondecreasing and $h(Cr)\le C^2 h(r)$ for $C\ge1$.

## Why it works

**CHECKED.** Truncating $Y=L_{\ell_n}$ at $4m_{n+1}/m_n$ loses at most $m_n/4$ of its $n$th moment. At least half the full moment remains. On this range take the largest dyadic value below or equal to $Y$ for $Y>0$. Its unrounded weight is at least $2^nY^n/m_n$. Weights less than one cost at most $1/(1-2^{-n})$ in total and larger weights retain half on rounding. For the upper bound sum the geometric series through $L/16$ before averaging. The extra entries cost at most $EL/16$ in total. All positive multiplicities require $A_k\ge m_1/4$, so small radii become prohibitively expensive at fixed $r>0$. The appended radii ensure continuity at zero.

**PROVED** use in SLE. Each actual test succeeds conditionally with probability at least half its mixed-law chance after an angle-mixing gap. Prior failures are known at the next test. Hence the probability of missing all ordinary entries is at most $\exp(-2^n/16)$, without independence. For the lower bound a measure of finite mass satisfying all late envelope inequalities satisfies the early ones after enlarging the constant finitely many times.

## Limits

Only the deterministic list is distribution-free. The application needs a common law, stopped conditional comparison and a mass supported on the trace. Exact moments need not be computationally accessible. I did not verify every Wiener-integral prescription in §5. The later explicit gauge uses different information.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no immediate use.** Repeating a threshold at many scale locations requires a fresh conditional chance at every location. A finite physical range or a shared holonomy fixing all repetitions defeats that assumption.
- **ARGUED · Exact gauges for random fractals (2026-12-22) · untested for three-dimensional loop-erased random walk.** Look for a restart law with all local moments and a uniform lower comparison after a scale gap. Moment existence alone is insufficient.
