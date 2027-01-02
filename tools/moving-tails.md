---
name: Transferring value and energy tails through moment matching
does: Bound two tails of a replacement density by lower moving thresholds on its input without a higher input moment.
use_when: A moment closure may create spikes or energetic tails on fibers whose mean scale is uncontrolled.
kind: comparison
field: Kinetic theory
status: proved
checked: CHECKED here, fractional-power test, energy split and limiting Gronwall argument
source: https://arxiv.org/pdf/2612.36458 §3.1–3.2, Prop 3.1 and Lemma 3.2, pp. 21–25
found: 2026-12-27
---

## Statement

PROVED in the polyatomic Gaussian setting. CHECKED abstract sufficient version. Work on one measure fiber with nonnegative densities $f,M$ of equal mass $\rho>0$. For a value bound suppose a positive auxiliary density $G$ has finite height $H\ge\|M\|_\infty$, and for $d>0$,
$$\int f\log(G/H)=-d\rho/2,\qquad \int(G/H)^{1/d}\le C\rho/H.$$
Then for $K\ge1$,
$$\int_{M>K^2}M\le 2\int_{f>K/2}f+C\rho/K.$$
Independently, let $e\ge1$, $\int ef=\int eM=\rho m<\infty$, $\int e^2M\le B\rho m^2$, and let $a\ge0$ be constant on the fiber. For $R\ge1$,
$$\int_{e+a>R^2}eM\le 2\int_{e+a>R/2}ef+2B\rho m/R.$$
Both bounds may be integrated over fibers with common constants and finite total mass and energy.

## Why it works

CHECKED. The inequality $e^u\ge1+u$ gives $\int f(G/H)^{1/d}\ge\rho/2$. When $M$ rises above $K^2$, the part with $f\le K/2$ costs at most $C\rho/(2K)$. In the paper $d=3+\delta$ and the Gaussian matching the full covariance and internal moment gives $C=d^{d/2}$ by rescaling. For energy, $a>R^2/2$ places the whole input above the lower threshold. Otherwise if $m\le R$, use $e>R^2/2$ and the output second moment. If $m>R$, the discarded input contributes at most $\rho R/2$.

PROVED application. In a mild iteration bound the supremum over approximants and past times of the tail by an initial tail plus an integral of tails with smaller thresholds tending to infinity, plus a vanishing error. For bounded monotone tails on a fixed time interval, dominated convergence gives $F_\infty(t)\le c\int_0^t F_\infty(s)ds$. Gronwall now gives zero even when the comparison factor exceeds one.

## Limits

The Gaussian height comparison and evolution bounds require separate proof. I did not check every approximation limit. The constant $d^{d/2}$ is costly if one treats an entire growing box as one fiber.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. Test on fixed-dimensional conditional densities first. Track both the weighted tail and the number of fibers. A product of independent narrow one-link laws already defeats a dimension-blind global value bound. Uniform integrability without a rate does not control the trace by itself.
