---
name: Eliminating an adaptive query by a short random translation
does: Identify the optimal finite-depth randomized error with distance to integral polynomials.
use_when: A discontinuous decision tree probes a continuous target with linear measurements.
kind: comparison
field: Banach space approximation
status: proved
checked: Codex checked the direction selection and simulated query by substitution
source: https://hexagonmath.org/2612.05936v1 Theorem 1.1, Lemmas 3.1–3.3 and Proposition 3.4
found: 2026-12-22
---

## Statement

PROVED. Let $h$ be bounded and norm-uniformly continuous on the closed unit ball $B$ of a real Banach space $X$. A rule uses an independent seed and finitely many continuous linear queries with a fixed depth bound per rule. Evaluations on each fixed vector are jointly measurable in seed and past real answers, as is the decoder. Then
$$
\inf_{\rm adaptive}\sup_{x\in B} E|A(x)-h(x)|
=\inf_{\rm nonadaptive}\sup_{x\in B} E|A(x)-h(x)|
=\inf_{P}\|P-h\|_\infty .
$$
Here $P$ ranges over finite real linear combinations of functions $\int\phi(x)^m d\nu(\phi)$, for nonnegative integers $m$ and regular probability laws on the weak-star dual unit ball.

## Why it works

Clip after rescaling to unit range. Induct on depth for expectations weighted by polynomials of bounded random linear evaluations. CHECKED. For the first query $a$, choose arbitrarily short $v$ nearly maximizing $\Pr[a(v)\ne0]$. Compare $v+x/n$ to see that $a(v)=0\ne a(x)$ is rare for each fixed $x$. Normalize $b=a/a(v)$ (zero on failure). A measurable hull of $\{\|b\|\le M\}$ gives bounded evaluations outside a small event, with null sets allowed to depend on $x$.

Shrink to $y=sx$, average along $y+tv$, $t$ uniform on $[0,1]$. Replace $b(y)$ by a grid mean $z$ of independent signs times $M$ with mean $b(y)$, using the polynomial probabilities as weights (truncate the row on the exceptional set). Feed $(t+z)a(v)$ to the continuation on $y+(t+z-b(y))v$. A later query $\lambda$ needs just $s(\lambda-\lambda(v)b)$ and a known offset. Translation of the integration interval costs at most $2E|z-b(y)|\le2M/\sqrt N$, even for discontinuous continuations. At depth zero polarize products and represent the bounded moment functional on the dual ball. Conversely sample and average the integral generators.

## Limits

The finite-span Hahn–Banach representation avoids a measurable selection. I did not check the separate geometric characterization in §4. Depth, weight size and sampling variance need not stay comparable.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. A cutoff-dependent measurement budget could diverge even with vanishing approximation error.
