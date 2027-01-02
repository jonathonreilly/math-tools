---
name: Rigidity from two periodic lifts of a quadratic source
does: Force a residual source factor to be constant by comparing two winding sectors at large lifts.
use_when: Two periodic responses share an unknown function and one argument differs by a constant under a square root.
kind: rigidity
field: Superconformal indices
status: proved
checked: Codex checked the density argument and derived a finite-error estimate and a Wilson test.
source: https://arxiv.org/pdf/2612.37267 Appendix B.2, (B.6), PDF pp. 45–47
found: 2026-12-29
---

## Statement

PROVED. Let $P,a>0$. If $f:\mathbb R\to\mathbb C$ is continuous and $P$-periodic and $g(x)=f(\sqrt{x^2+a})$ is also $P$-periodic, then $g=f$ is constant.

CHECKED extension. If both functions are periodic, $f$ is $L$-Lipschitz, and $|g(x)-f(\sqrt{x^2+a})|\le\epsilon$ on all real lifts, then $\|g-f\|_\infty\le\epsilon$. For each $A>0$,
\[
 \sup_{x,y}|f(x)-f(y)|\le
 2\epsilon\left(1+\frac{2AP+3P^2}{a}\right)+\frac{La}{2A}.
\]

## Why it works

For $x_N=x+NP$ the increment $\sqrt{x_N^2+a}-x_N$ tends to zero. Periodicity and continuity compare $g(x)$ with $f(x)$ at cost at most $\epsilon$. The exact case allows iteration at $\sqrt{x^2+na}$, an unbounded sequence of vanishing spacing, hence dense modulo $P$. CHECKED. In the approximate case lift $x$ into $[A,A+P)$ and $y$ into $[x,x+P)$. Take $n=\lceil(y^2-x^2)/a\rceil$. Each step costs at most $2\epsilon$ and the overshoot is at most $a/(2A)$.

The paper uses a residual factor $R(b_0-cx^2 v)$ after Gaussian completion. A one-string shift by $-Dv$ gives $a=D/c$. Repeat along each independently varied column $v$.

## Limits

Periodicity must hold separately and the same factor must serve both sectors. One chart is insufficient. Analytic continuation outside the swept region needs extra hypotheses. The common contour and absence of extra boundary contributions are assumptions. I did not derive localization or check the index expansions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Failed for a literal one-plaquette ansatz. With $P=2\pi$, $a=\pi^2$, $f(x)=\exp(\beta(\cos x-1))$, comparison at zero forces $2\epsilon\ge1-e^{-2\beta}$. It also fails to distinguish U(1). A viable test must first factor off the known nonconstant weight and exhibit a shared residual.
