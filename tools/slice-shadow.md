---
name: Shadow expansion from a spread of slice ratios
does: Gain a factor of the alphabet size over an adjacent-layer ratio estimate by accumulating slice increments.
use_when: Compression leaves a single partial slice and neighboring slices have slowly changing expansion factors.
kind: bound
field: Extremal combinatorics
status: proved
checked: CHECKED the median split and the constant from the slice estimates by hand.
source: https://arxiv.org/pdf/2612.37176v2 §3, Thm. 3.1 and §3.3, pp. 10–14
found: 2026-12-28
---

## Statement

PROVED. Let $t,n$ be integers, $t\ge3$, $n\ge501+150\ln t$. In $\{0,\ldots,t-1\}^n$ let $L_j$ denote rank (coordinate sum) $j$, $\ell_j=|L_j|$, $\rho_j=\ell_{j+1}/\ell_j$. For $|j-(t-1)n/2|\le t$ and any $B\subset L_j$, the set of legal single-coordinate increments satisfies
$$|N^+(B)|\ge\rho_j|B|+\frac{1.89}{tn}\min(|B|,\ell_j-|B|).$$

## Why it works

CITED Clements–Lindström reduces to a lexicographic segment with largest first coordinates first. Let $W$ be the first coordinate of a uniform rank-$j$ point. For value $w$ let $r_w$ be the ratio of target to source slice sizes. Full slices cover their next slices, and CITED normalized matching gives ratio at least $r_w$ on the partial slice. Order the ratios as a decreasing step function $r$ on a unit interval with lengths $\Pr(W=w)$. The normalized excess at fraction $x$ is at least $\Phi(x)=\int_0^x(r-\rho_j)$, concave with zero endpoints.

CHECKED. Split the law into upper and lower halves, splitting an atom if necessary. Then $4\Phi(1/2)$ is their difference of mean ratios. Lemma 3.4 gives gaps at least $9/(t^2(n-1))$ and atom masses at least $1/(1.051t)$. The half-mean difference in $W$ is twice its mean absolute distance from a median, hence at least $(t^2-1)/(2.102t)\ge0.42t$. Interpolate from the midpoint to get $9(0.42)/2=1.89$.

## Limits

The minimum with the complement cannot be dropped for a full layer. I did not audit all local Fourier estimates in Lemma 3.4.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. Wilson configurations lack an identified compression order minimizing the relevant shadow.
