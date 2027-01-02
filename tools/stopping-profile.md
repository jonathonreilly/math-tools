---
name: Recovering a success polynomial from stopping times
does: Reconstruct a hidden Bernoulli success profile by adding interchangeable independent branches and measuring mean uniform sampling times.
use_when: A monotone property has an exact stopping-time oracle and a gadget that multiplies its success probability.
kind: computation-to-proof
field: Counting complexity and graph theory
status: proved
checked: Codex checked the beta-integral identity and supplied a sign-change proof of invertibility
source: https://arxiv.org/pdf/2612.35538v1 Theorem 3.1 and §7.5, pp. 28–29, equations (10)–(11)
found: 2026-12-26
---

## Statement

PROVED for $\omega(u)=1-u^2$ and $(1-u)^2$. CHECKED generalization. For $j=0,\dots,q-1$ sample iid uniformly with replacement from an $n_j$-element set until the distinct elements satisfy a fixed upward-closed success property (possibly different for each $j$, full set successful). Let the mean be $T_j$. Under independent inclusion of each element with probability $1-u$, suppose success has probability $\omega(u)^{a+j}\psi(u)$, where $a\ge0$ is integral, $\omega$ a known strictly decreasing polynomial positive on $(0,1)$ with $\omega(0)=1$, and $\psi(0)=1$, $\deg\psi\le q$. Then these $q$ exact means determine $\psi$ and hence the number $2^{n_0}\omega(1/2)^a\psi(1/2)$ of successful subsets in the base instance.

## Why it works

CHECKED. A failing $k$-set contributes $1/[(n_j-k)\binom{n_j}k]$ to $T_j/n_j$ by the uniform order of new coupons and their geometric waiting times. This equals $\int_0^1(1-u)^k u^{n_j-k-1}\,du$. Thus subtract $\int_0^1(1-\omega^{a+j})/u\,du$ from $T_j/n_j$ to get $\int_0^1\omega^{a+j}\delta\,du$, $\delta=(1-\psi)/u$. If two answers differ by a nonzero polynomial $p$ of degree $<q$ in $\delta$, multiply it by $\prod_r(\omega(u)-\omega(r))$ over its interior sign changes. The product has fixed sign and nonzero integral against $\omega^a$, contradicting the vanishing moments.

PROVED application. Twin leaves at each added centre force at least one leaf for vertex or edge resolution, both for mixed resolution. Shields equalize the distances to a test pair from outside its designated endpoint set, leaving the test polynomial unchanged.

## Limits

Exact interpolation can be ill-conditioned. A constant multiplier repeats the same moment. I checked the separating-set mechanism but did not replay the full hardness reduction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Exact independent gadget factors are unavailable when Wilson plaquettes share links.
- Two-terminal network reliability (2026-12-26) · CHECKED. Append $j$ disjoint pairs of parallel edges in series with the original network, observing edge coupons. Each stage succeeds with probability $1-u^2$. With $q$ original edges and connected terminals in the full graph, $q$ mean stopping times determine its entire reliability polynomial.
