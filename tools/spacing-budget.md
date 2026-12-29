---
name: Spacing at the actual target in a prime-power count
does: Make the determinant spacing parameter depend on the block length instead of the far endpoint.
use_when: A high-power incidence estimate is multiplied by a search length which is itself chosen by the proof.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex by bounding the proposed search ratio before charging the spacing loss.
source: https://doi.org/10.5281/zenodo.25650282 §§6–7, Thm A′, (7.3), Remark 7.2, pp. 16–19
found: 2026-12-26
---

## Statement

**PROVED using a CITED determinant theorem.** Let $m\ge16$, $2\le l<m$ be integers, $0<\epsilon\le1/10$, $L=\log l$, $K=(\log m)/L$, $\beta=(\log\log m)/L$,
$$
N=\left\lfloor\frac{\log m}{1+(1+2\beta)L}\right\rfloor,\quad s=K-N,\quad
\Lambda=\log(4e^2L^{3/2}/\epsilon),\quad
J'=s+2+\frac{2K\log(2K)}{L}+\sqrt{\frac{2K^2\Lambda+4}{L}} .
$$
If $l\ge4(\log m)^2\log\log m/\epsilon$ and $N\ge2$, some integer in $(m-l,m]$ has a prime factor exceeding
$$
Y=l\lambda,\qquad
\lambda=\frac{(1-3\epsilon-1/K-4/L)\log m}{J'\log4}.
$$

## Why it works

**CHECKED.** For $\lambda\ge1$, use $J'>K\sqrt{2\Lambda/L}$ immediately, so $\lambda<L^{3/2}/4$ since $L>2$ and $\Lambda>6.7$. The density loss $e^2e^{-\Lambda}=\epsilon/(4L^{3/2})$ is thus below $\epsilon/(16\lambda)$. It is the product with $Y$ that matters.

**CITED** Razeghi's interpolation estimate (Thm 7.1). **PROVED** parameter application. For integer $J'<\kappa<K$, take $r_1=\lfloor(\kappa-s)/2\rfloor$, $r_0=N-r_1$. The spacing term in the count of primes $l<p\le Y$ with $m\bmod p^\kappa<l$ is at most the density above times $Y$. The endpoint term is at most $K(K+2)\log\log m$. Summing the counts times $\log Y$ costs at most $3\epsilon l\log m/8$. Powers through $\lfloor J'\rfloor$ cost at most $J'Y\log4$. Their sum cannot supply $\log\binom ml-\pi(l)\log m$, the mass required of large primes.

## Limits

For $\lambda<1$ use the CITED Sylvester–Schur theorem since $N\ge2$ implies $m>l^2$. The source reports its Lean version with $\lceil J'\rceil$ in the denominator. I did not replay it, verify the external determinant proof or check the complete patching of ranges in §8.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Replacing a cutoff-dependent upper bound by a smaller self-consistent target helps only when another inequality already bounds that target. The torus estimate supplies no incidence spacing.
- Erdős problem 961 (2026-12-26) · PROVED in the source as a partial bound in combination with other ranges. The companion obstruction limits improvements from the same independent spacing tests.
