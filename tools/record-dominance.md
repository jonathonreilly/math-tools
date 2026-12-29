---
name: Forcing polynomial roots by separated suffix records
does: Convert records of logarithmic magnitude deficits into ordered probes with prescribed signs.
use_when: A random power sum needs many sign changes despite all intermediate terms.
kind: construction
field: Random polynomials
status: proved
checked: CHECKED by Codex (bounding both competing tails and summing the record probabilities).
source: https://hexagonmath.org/2612.07471v2 §2, deterministic and record lemmas, single-scale proposition
found: 2026-12-27
---

## Statement

PROVED. Let $P(x)=\sum_{j=0}^n a_jx^j$, $n\ge1$, $|a_j|=e^{h-D_j}$ with $D_j\ge0$. Select indices with $D_j\ge1$ and $D_l\ge(n+2)^2D_j$ for every $l>j$. Each sign change in the selected subsequence forces a distinct root in $(1,\infty)$. For iid $a_j=\epsilon_j\exp(-e^{MU_j})$, independent fair signs and independent uniforms on $[0,1]$, $M>0$, the expected number of real roots is at least
$$2[(1-n(n+1)\delta)H_{n+1}-1],\qquad \delta=2\log(n+2)/M.$$

## Why it works

CHECKED. At $\log x_j=(n+2)D_j$ the log ratio of term $j$ to term $l$ is $D_l-D_j+(j-l)(n+2)D_j$. It exceeds or equals $n+1$ even for the worst earlier or later competitor. Thus all $n$ competitors together lose. The selected probes increase. Except on a permutation-invariant event of probability at most $n(n+1)\delta$, the uniforms are pairwise separated by at least $\delta$, so every right-to-left minimum qualifies. Given separation the expected count is $H_{n+1}$ by exchangeability. Adjacent signs differ with probability $1/2$. Reflection and reversal give four equal contributions.

## Limits

The construction separates deficits towards small coefficients. Sending $M$ to infinity for each degree does not give one law for infinitely many degrees. The source also nests scales for that purpose. Only the one-scale argument was checked here.

## Tried on

- Chad conjecture (2026-12-27). PROVED sharpness from below at each degree in the supremum over atomless symmetric laws. The upper inequality remains separate.
- Yang–Mills (2026-12-27). ARGUED, no use seen. Positive real Wilson weights lack the sign changes needed for this construction.
