---
name: Dual slope test for mass leakage
does: Detect when one optimizing profile saturates a mass constraint and when missing mass escapes diffusely.
use_when: The defect scales like volume while energy scales with a lower power and several profiles compete.
kind: concentration
field: Calculus of variations
status: proved
checked: CHECKED by Codex for profile exclusion, endpoint scaling and the broad-bump recovery
source: https://hexagonmath.org/2612.08339v1 · §§1–4, dual variational parameter and matching the deviation
found: 2026-12-26
---

## Statement

PROVED. For real $v\in H^1(\mathbb R^d)$, $d\ge3$, let $K=\int|\nabla v|^2$, $M=\int v^2$, $X=\int(1-e^{-v^2})$, $D=M-X$, $p=d/(d-2)$. Minimize K at $M=1$, $X\le u$, $0<u<1$. Relax to countably many profiles with $\sum M_i\le1,\ \sum D_i\ge1-u$, minimizing $\sum K_i$. The infima agree. Put
$$A(a)=\sup_{K=1}(aM-X),\quad u(a)=a-A(a)/M(w_a)$$
for $0<a<1$ and a nonnegative maximizer $w_a$. The increasing parameter covers $(0,u_c)$ with $u_c=1$ for d=3,4. For $d\ge5$ take also $a=1$ in homogeneous Sobolev space using the combined integrand D. Then $w_1$ has finite mass and $u_c=1-A(1)/M(w_1)>2/d$. The relaxed optimum is one profile of mass one through the threshold and $(1-u)/(1-u_c)$ above it. Above it the original infimum is unattained.

## Why it works

CHECKED. Spatial dilation gives $a-u\le\sum_i(aM_i-X_i)\le A(a)\sum_i K_i^p\le A(a)(\sum_i K_i)^p$. At $u(a)$ dilate $w_a$ to unit mass. Above threshold dilate $w_1$ to $D=1-u$. Equality forces a single nonzero term because $p>1$. A tiny excess in D permits compact approximation and a distant mass-filling bump of radius R and energy $O(R^{-2})$.

At fixed K, $v_t(x)=t v(t^{2/(d-2)}x)$ makes D strictly decreasing in t for $p\ge2$ by $ (y-1+e^{-y})/y^2=\int_0^1(1-s)e^{-sy}\,ds$. This excludes an attained finite-mass endpoint there.

## Limits

The inequality alone does not ensure a continuous family of exposed optimizers. The paper uses compactness and CITED radial uniqueness theorems. I did not recheck those inputs or the separate two-dimensional problem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct mass-gap estimate. The four-dimensional endpoint is a useful warning about a minimizing sequence spreading out. A family of diffuse bumps with fixed norm and vanishing cost defeats a proposed localization principle.
