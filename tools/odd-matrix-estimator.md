---
name: Odd matrix powers turn estimation error into concentration
does: Bound high moments of operator-norm fluctuations by the error of any noisy estimator under a variance contraction.
use_when: A scalar conditional expectation contracts and an estimator can be built for a random matrix.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: Codex checked centering after doubling, the Schatten bound and dimension cost.
source: https://hexagonmath.org/2612.08221v1 §8, matrix lemma following the conditional channel decomposition
found: 2026-12-26
---

## Statement

PROVED (explicit form of the argument). Suppose $A$ has finite support, $W$ is an observation, and under two independent copies the conditional expectation onto $(W,W')$ contracts the $L^2$ norm of every centered function of $(A,A')$ by a factor at most $1/2$. Let $B(A),\widehat B(W)$ be real $r\times s$ matrices with finite $2m$ moments, $m$ a positive odd integer. Write $\|X\|_{[p]}=(E\|X\|_{\rm op}^p)^{1/p}$. Then
$$\|B-EB\|_{[2m]}\le
\frac{2(r+s)^{1/(2m)}}{(1+\sqrt3/2)^{1/m}-1}
\|\widehat B-B\|_{[2m]}.$$
In particular the loss is $O(m)$ for $m\gtrsim\log(r+s)$.

## Why it works

CHECKED. Replace each matrix by the symmetric block matrix with it and its transpose off the diagonal. Difference two independent copies, writing $D=B-B'$ and $\widehat D=\widehat B-\widehat B'$. Since swapping copies negates $D$, every entry of $D^m$ is centered. For $N_p(X)=(E\operatorname{tr}|X|^p)^{1/p}$ let $x=N_{2m}(D), y=N_{2m}(\widehat D-D)$. Orthogonal projection and the contraction entrywise give
$$\sqrt3\,x^m/2\le N_2(\widehat D^m-D^m)\le (x+y)^m-x^m.$$
Expand in ordered words and apply Schatten and scalar Hölder to each. Solve for $x$, use conditional Jensen for the original centered matrix and bound $y$ by twice the dimension factor times the estimator error.

## Limits

ARGUED. Even powers need not center. A uniform comparison of moments requires either a fixed dimension or explicit control of the displayed factor. I did not check the high-dimensional Ramsey application.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — untested for estimated boundary response matrices. Check the conditional contraction after removing labels and track both the moment order and representation dimension. If a fixed error is multiplied by an unbounded logarithm this gives no cutoff-uniform gain.
