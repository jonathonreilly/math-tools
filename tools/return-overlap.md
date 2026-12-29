---
name: Charging deficient transition pairs to excess returns
does: Contract a full excited trace by testing pair overlap with one endpoint sampled from the excess diagonal.
use_when: Most pairs mix easily but rare initial states can support nearly invariant modes.
kind: decay-and-gaps
field: Reversible Markov operators
status: conditional
checked: CHECKED by Codex by Hilbert space integration and a two-state example, Lean 4.33.1 for the scalar step and budget
source: https://doi.org/10.5281/zenodo.25649165 pp. 24–25 Lemma 6.1 for conditional overlap. New trace application here, compare trace-weighted-pruning.md in the library
found: 2026-12-26
---

## Statement

CHECKED conditional synthesis. Let P be a reversible Markov operator on a standard probability space with stationary law \(\pi\). Suppose \(P^u\) has a symmetric nonnegative square-integrable density relative to \(\pi\), u a positive integer. Write \(p_j\) for kernels of powers, defining diagonals by convolution. For \(t=2ju,\ j\ge1\), set
\[
 s_t=\operatorname{Tr}(P^t)-1,\qquad
 g_t(x)=p_t(x,x)-1=\|p_{t/2}(x,\cdot)-1\|_2^2.
\]
For \(0<a\le1\), define
\[
 B(x)=\int(1-p_{2u}(x,y)/a)_+\,d\pi(y),\qquad
 b_t=\int g_t B\,d\pi .
\]
Then \(s_{t+2u}\le(1-a)s_t+2ab_t\). In particular, if \(a=1/2,\ 8 b_t\le s_t\) at \(t=2u,4u,\ldots,126u\), and \(s_{2u}\le65536\), then \(s_{128u}<1/100000\).

## Why it works

CHECKED. The pair overlap is an integral of products, \(p_{2u}(x,y)=\int p_u(x,z)p_u(y,z)d\pi(z)\). Set \(f_x=p_{t/2}(x,\cdot)-1\) and \(D(x,y)=\|f_x-f_y\|^2/2\). Under the independent law \(\pi^2\), \(E D=s_t\) by centering. Under the law with density \(p_{2u}\), the marginals stay fixed and the inner product term integrates to \(s_{t+2u}\) by convolution. Thus
\[
 s_t-s_{t+2u}=E[p_{2u}D]\ge a\{s_t-E[(1-p_{2u}/a)_+D]\}.
\]
Use \(D\le g_t(x)+g_t(y)\) and symmetry. This pays for bad pairs under a measure chosen by the actual variance, as opposed to a worst-case set of rows. The scalar step gives factor \(5/8\) and \(65536(5/8)^{63}<10^{-5}\). The same calculation follows mode by mode by integrating the squared eigenfunction difference against the reversible transition.

## Limits

CHECKED stress test. Take \(0<\eta,\lambda<1\) and \(P=\lambda I+(1-\lambda)\Pi\) on two states of masses \(\eta,1-\eta\), where \(\Pi\) refreshes from stationarity. Then \(s_t=\lambda^t\) and the probability \(g_t\pi/s_t\) swaps the masses. At \(a=1/2\), the ratio \(b_t/s_t\) is
\((\eta^2+(1-\eta)^2)(2\lambda^{2u}-1)_+\).
Using \(\pi\) in place of the excess law gives \(2\eta(1-\eta)\) times the same positive part. As \(\eta\to0,\lambda\to1\) the latter vanishes and the actual error tends to one. No pointwise estimate of the kernel on a null diagonal is used.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. On a spatial cube \(D=256u\) use the Markov transform by a positive ground state of the full transfer. The trace bound gives \(H_D(D/2)\le2s_{128u}<1/50000\). Apply the last four-axis calculation in [dyadic-spatial-loss](dyadic-spatial-loss.md). First test an electric-flux sector for small transition overlap under the **excess** return law. The ground-state normalization, short-time trace bound and 63 comparisons must be controlled on the prescribed meshes. This gives a different input from a restricted Poincaré inequality.
