---
name: Changing an endpoint transition while preserving both half paths
does: Builds a positive change of path law invisible to either half and controls the resulting operator perturbation.
use_when: One needs to test whether two one-sided laws pin down a coupling across a seam.
kind: counterexample
field: Stationary Markov processes
status: proved
checked: CHECKED by Codex — checked conditional centering, the operator factorization and the dissipation comparison.
source: https://hexagonmath.org/2612.09625v1 §§6–7, stopped observation and cell laws, also §8
found: 2026-12-28
---

## Statement

PROVED. Let a stationary Markov process with law $\mu$ at each time have path law invariant under time reversal followed by a state involution inducing $Uf=f\circ\iota$ on real $L^2(\mu)$. For a bounded length-$h$ path statistic $|Z|\le1$ centered conditional on its start, set $T f(x)=E_x[Z f(X_h)]$. On a cell of length $2h$ take $Z^+$ on the second half and $Z^-$ on the reversed, involuted first half. For $|\lambda|<1$ multiply the law by $1+\lambda Z^-Z^+$. Both half-path laws are preserved. The endpoint transition $K$ preserves $\mu$ and satisfies
$$\langle g,(K-P_{2h})f\rangle=\lambda\langle UTUg,Tf\rangle,\quad
\|f\|^2-\|Kf\|^2\ge(1-|\lambda|)(\|f\|^2-\|P_{2h}f\|^2).$$

## Why it works

CHECKED. Given the midpoint the halves are independent and each mark has zero conditional mean. For the joint test the two conditional expectations are $(TUg)(\iota X_h)$ and $(Tf)(X_h)$. The endpoint tilt with coefficient $\operatorname{sign}\lambda$ is itself nonnegative and stationary at its endpoints. Mix its contraction with $P_{2h}$ and use convexity of squared norm. Also $\|Tf\|^2\le\|f\|^2-\|P_hf\|^2$ by subtracting the conditional mean.

## Limits

The tilted cell need not be Markov inside. In the source the marks come from a stopped additional martingale orthogonal to the driving ones, and a discounted sum over endpoint powers shows separation survives composition. I did not verify existence of that martingale or the full continuum passage. This differs from the finite stationary word construction in endpoint-joinings.md by specifying the operator and its energy loss.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Worked as a negative test for deductions from the two halves alone. For a uniform independent sign at each of three times take $Z$ to be the terminal sign of a half. The new endpoint kernel has eigenvalues $1,\lambda$. Its trace ratio changes although both adjacent pair laws agree. Check conditional independence at the midpoint first. This tilt violates it, so cannot refute an argument using exact Wilson gluing.

CHECKED. With $\lambda=1/10$ each triple $(a,b,c)$ of signs has mass $(10+ac)/80$. Summing out either outer sign gives $1/4$ for each adjacent pair. The endpoint transition is $\left(\begin{smallmatrix}11&9\\9&11\end{smallmatrix}\right)/20$. Its ratio $(\operatorname{tr}K)^2/\operatorname{tr}(K^2)$ is $121/101$, compared with one for the independent law. The log difference is at least $20/121>1/100$ by integration of $1/t$. Lean in work/Checks.lean checks the finite sums, failure of conditional independence, ratio and cleared margin.
