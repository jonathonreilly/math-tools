---
name: Separate copies before coefficient extraction
does: Lower-bound the coefficient for an exact partition by weighted one-site capacity estimates.
use_when: Independent fixed-size subset laws are Lorentzian and a different group must be allowed to miss each site.
kind: algebraic
field: Lorentzian polynomials
status: proved
checked: One-site scaling and exact accounting of all weights (Codex, by hand)
source: https://hexagonmath.org/2612.08279v1 §12 Theorems 8–9 pp. 15–16
found: 2026-12-26
---

## Statement

PROVED. Take $k\ge2$ nonzero homogeneous multiaffine Lorentzian polynomials $Q_i$ on the same $s\ge1$ variables of degrees $s-a_i$, $\sum_i a_i=s$. Here Lorentzian means nonnegative coefficients, support with symmetric unit exchange, and at most one positive Hessian eigenvalue for each quadratic partial derivative (automatic in degrees below two). Write $Q=\prod Q_i$, $v=(k-1)\mathbf1$, $\operatorname{cap}_v Q=\inf_{x>0}Q(x)/x^v$. For $\lambda_i>0$ and elementary symmetric functions $e_j$ including $e_0=1$, put
$$C=\max_{p_i\ge0,\ \sum p_i=1}\inf_{r>0}\sum_{j=0}^k j!\,e_j((\lambda_i p_i)_i)r^{1-j}.$$
Then $\operatorname{cap}_v Q\le(\max_i\lambda_i)C^{s-1}[x^v]Q/\prod_i\lambda_i^{a_i}$. For probability generators with expected total inclusion $k-1$ at each site the capacity is one by Jensen, so this gives a lower bound on exact coverage by the complements.

## Why it works

Keep separate copies until extracting a site. At fixed other positive variables write its polynomial as $\sum_T d_T x_{[k]\setminus T}$. The paper inducts with the Lorentzian tangent inequality to obtain $A^{j-1}d_T\le j!\prod_{i\in T}b_i$ for $|T|=j\ge1$, $A=d_\varnothing$, $b_i=d_{\{i\}}$. CHECKED. Set $W=\sum b_i/\lambda_i$, $p_i=b_i/(\lambda_i W)$ and specialize all copies to $t=rW/A$. After dividing by $t^{k-1}$ the bound is $W$ times the displayed sum. If $A=0$ use $t\to\infty$, and if $W=0<A$ use $t\downarrow0$.

Extract $W$ as $[t^{k-1}]g(\lambda_1 t,\dots,\lambda_k t)/\prod\lambda_i$. CITED closure under nonnegative substitution, differentiation and specialization keeps this step available. Take infima over remaining fields. At the final site only degree $k-1$ survives, costing $\max\lambda_i$. Each group misses exactly $a_i$ times, explaining the denominator.

## Limits

One cannot just identify copies before weighting. The sharpness construction and underlying tangent inequality were not independently checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. For a positive surface expansion test whether a local allocation polynomial even has exchange support. Parity-restricted sheets that permit no unit exchanges immediately kill this application.
