---
name: Rational perturbations of a rank-one logarithm matrix
does: Classify possible logarithmic remainders of a shifted rank-one matrix by the degree of one exceptional period.
use_when: The independent logarithm coordinates are known only modulo a rational line.
kind: rigidity
field: Transcendence theory
status: conditional
checked: Both coefficients and quadratic realization by Codex
source: https://hexagonmath.org/2612.07714v2 §2, proof of the sharp theorem from the period theorem, and §6
found: 2026-12-26
---

## Statement

PROVED conditional reduction. Put $\tau=2\pi i$, $\Lambda=\{u\in\mathbb C:e^u\in\overline{\mathbb Q}^{\,*}\}$. Let $F$ be a field with $\mathbb Q\subsetneq F\subseteq\mathbb C$. Assume lifts of a rational basis of $\Lambda/\mathbb Q\tau$ are algebraically independent over $F(\tau)$. For two complex two-vectors $x,y$, each having rationally independent coordinates, and $\beta\in M_2(F)$, the possible matrices $M=xy^t-\beta$ with entries in $\Lambda$ are
$$\begin{cases}\tau M_2(\mathbb Q)&\tau\in F,\\
\{0\}\cup\tau\,GL_2(\mathbb Q)&[F(\tau):F]=2,\\
\{0\}&[F(\tau):F]>2\text{ or infinite}.\end{cases}$$

## Why it works

Move any independent coordinate by $t$. The determinant was a polynomial vanishing at independent inputs, so $\det(xy^t+tA)$ vanishes identically for the rational coefficient matrix $A$. CHECKED. The quadratic term forces rank at most one. If $A=ab^t\ne0$ with rational factors, the linear term is $\det[x,a]\det[y,b]\ne0$. Thus $M=\tau A_0$ with rational $A_0$. Apply the same test to the pencil $\det(\beta+TA_0)$ if identically zero. Otherwise its degree is at most two and it has root $\tau$.

If $\tau^2+b\tau+c=0$, the outer product $(1,\tau+b)^t(\tau,1)$ differs from $\tau I$ by an $F$-matrix. Multiply on the left by a rational invertible matrix. When $\tau\in F$ take both vectors $(1,\tau)^t$. Zero uses any element of $F$ outside $\mathbb Q$.

## Limits

The independence premise is the hard part. The source separates weighted periods by derivations fixing lower weights, with CITED comparison input. I did not validate the period theorem or the Lean projects.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Wilson observables do not supply these independent coordinates.
