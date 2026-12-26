---
name: Posterior thinning along an output-selected path
does: Constructs bounded-likelihood perturbations that add arbitrarily large cost even on a path chosen after perturbation.
use_when: The full candidate region grows by only order h sites per height and the selected path encounters a positive usable fraction.
kind: comparison
field: First-passage percolation
status: proved
checked: CHECKED here by Bayes, the exact second moment, partial summation and a dimension obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/No-bigeodesics-in-planar-first-passage-percolation-September-24-2026/main.pdf — §7, uniform likelihood, individual-output posterior and divergent gain lemmas
found: 2026-12-22
---

## Statement

**PROVED** (§7, finite-region form). On a product of iid weights of law $G$ on $[0,\infty)$ choose $a<b$, $p_a=G[0,a]>0$, $p_b=G[b,\infty)>0$. In a deterministic finite region with at most $C(h+1)$ edges of integer height $h\ge0$ set $\delta_h=\eta/((h+2)\log(h+2))$, $0<\delta_0\le p_a/2$. Independently at each edge replace a weight $\le a$ with probability $\delta_h/p_a$ by a fresh draw from $G$ conditioned on $[b,\infty)$. Else keep it. Write $Y$ for the output, including the unchanged exterior. For its likelihood $L$ relative to the original product law,
$$\mathbb E L^2\le\exp\left[(p_a^{-1}+p_b^{-1})C\sum_{h\ge0}(h+1)\delta_h^2\right].$$

Suppose a list of $R$ distinct edges in the region is chosen measurably from $Y$ alone, with $h(e_j)\le j$ and at least $d/2$ outputs $\ge b$ in every prefix $n_0\le d\le R$. For fixed $n_0$ there exists $R_0$ independent of the target $M>0$ and then $R(M)\ge R_0$ such that for $R\ge R(M)$, conditional on any such output (a.s.), with probability at least $3/4$ there is a replacement in the first $R_0$ and total gain at least $M$.

## Why it works

**CHECKED.** The one-edge likelihood is $1-\delta_h1_{[0,a]}/p_a+\delta_h1_{[b,\infty)}/p_b$, with second moment $1+(1/p_a+1/p_b)\delta_h^2$. Given the one output field, the hidden replacement flags remain independent with probabilities $1_{Y_e\ge b}\delta_h/(p_b+\delta_h)$. The list is now fixed. Partial summation bounds the conditional mean count through $d$ below by
$$\frac{n_0\delta_{n_0}+\sum_{j=n_0+1}^d\delta_j}{2(p_b+\delta_0)}.$$
This diverges while the likelihood exponent stays finite. Variance is at most the mean. Require means at least $8$ and $\max(32,2\lceil M/(b-a)\rceil)$ at the two cutoffs. Chebyshev costs at most $1/8$ per failure.

## Limits

Conditioning on a second overlapping output can reveal flags. The path's availability and usable fraction are additional inputs, and no reasonable numerical radius is promised by log-log divergence. **CITED** bounded-density Bernoulli changes predate this paper. The posterior after selection and the two radii are the useful combination. I did not check the full bigeodesic selection argument.

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), failed for a full four-dimensional cone.** With $\asymp h^3$ sites per shell and one usable hit per shell, $\sum\delta_h\le(\sum h^3\delta_h^2)^{1/2}(\sum h^{-3})^{1/2}$ for $h\ge1$. Even independent variables would fail to yield the divergent gain at bounded quadratic cost. A thinner selection or many more hits would be essential.
- **ARGUED · Higher-dimensional bigeodesics (2026-12-22), untested.** Measure the transverse growth of a deterministic confining tube first. The same obstruction already starts at quadratic shell growth for a single hit.
