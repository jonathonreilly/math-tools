---
name: Antithetic projection of union-bounded families
does: Shorten a union-bounded family without losing expected measure and confine failures to one extremal layer.
use_when: Exchangeable completions can be sampled by size and a forbidden tuple has to miss a suffix point.
kind: local-to-global
field: Extremal set theory
status: proved
checked: Codex checked both couplings, the integer slack and the equality case of the suffix budget.
source: https://arxiv.org/pdf/2612.36093v1 pp. 3–5, Claims 3.1–3.2 and the remaining obstruction
found: 2026-12-28
---

## Statement

PROVED · Take integers $r,d\ge2$, $t\ge1$, $N=t+r(d-1)<m\le\min(n,N+r)$. A downset $\mathcal G\subseteq2^{[m]}$ is closed under shifting a point right to a vacant position. Every $r$ members (repeats allowed) have union of size at most $m-t$. Let $X$ have independent inclusion probability $0<p\le1/2$, or be a uniform $k$-set of $[n]$ with $t\le k\le n$ and $n\ge2k-t+3-r$. Write $D_j=[j]\setminus X$.

Independently of $X$ sample one suffix $Y_i$ per possible size $i$ of $D_N$. Retain a prefix $P\subseteq[N]$ of possible size if $P\cup Y_{|P|}\in\mathcal G$. Then the expected probability of retaining $D_N$ is $\Pr(D_m\in\mathcal G)$. The coupling below ensures that any retained $r$-tuple covering more than $N-t$ points requires $m=N+r$ and consists entirely of $d$-sets admitting no nonempty suffix in $\mathcal G$.

## Why it works

CHECKED · Give positions after $N$ common independent uniform labels. Intersect all samples with $S=(N,m]$. For $i\ge d$ take labels $\le1-p$, otherwise labels $>p$. In the uniform case take the first, respectively last, $n-k-i$ positions in label order. Each marginal is the conditional suffix law by exchangeability.

In a violating tuple, move duplicated prefix occurrences to distinct unused suffix points. Exhaustion would already violate the original bound. Thus the sum of prefix sizes plus the size of the suffix union is at most $m-t$. A large and a small member together cover $S$ in the product case. In the slice case replace any other empty prefix by the large one. The two segments must be disjoint or cover everything. In the disjoint case their sizes plus the two prefix sizes, discounting positions beyond $m$, give at least $m+n-2k$. Adding $r-2$ nonempty prefixes gives at least $m-t+1$. So all are large, as all small cannot violate. The budget is then tight at $rd$ even with arbitrary allowed completions.

## Limits

At full length the residual layer can really occur in the family of all sets of size at most $d$. Removing it indiscriminately loses the measure guarantee. The separate marked deletion and weight argument in §§4–6 is outside this check.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No use seen for Wilson integration. Link conditionals are neither exchangeable by prefix size nor right-shift closed.
