---
name: Recovering the finite part of a weight from bounded corners
does: Detect forced enlargement of a dense domain by bounded compressions or a closed unit sublevel.
use_when: A positive bimodule map respects bounded monotone limits but the proposed domain may be too small.
kind: local-to-global
field: Von Neumann algebras
status: proved
checked: Codex checked the spectral cut, the bounded-corner implication and the sublevel argument.
source: https://hexagonmath.org/2612.06641v1 §1 Theorems A–B and §§3–4 proofs
found: 2026-12-26
---

## Statement

PROVED. Let $N\subset M$ be unital von Neumann algebras with common unit. Let $\mathfrak m\subset M$ be a $\sigma$-weakly dense $*$-subalgebra spanned by its positives and stable under left and right multiplication by $N$. Let $S:\mathfrak m\to N$ be positive linear and $N$-bimodular. Assume every increasing net in $\mathfrak m_+$ bounded both in norm and in image norm has supremum in $\mathfrak m$ and $S$ preserves it.
There is a largest normal semifinite operator-valued weight $E:M_+\to\widehat N_+$ extending $S$ (extended positives may be unbounded). For $x\ge0$, $E(x)$ is bounded exactly when there are projections $f_i\uparrow1$ in $N$ with $f_ixf_i\in\mathfrak m$ and $\sup_i\|S(f_ixf_i)\|<\infty$. Their images converge strongly to $E(x)$. An extension with finite part exactly $\mathfrak m$ exists iff $\{x\in\mathfrak m_+: S(x)\le1\}$ is $\sigma$-weakly closed. It is then unique.

## Why it works

Use a sum $\varphi$ of normal positive functionals on disjoint supports covering 1. Scalarize by the least cost $\sup_n\varphi S(z_n)$ over bounded increasing positive domain sequences with $\sup z_n\ge x$. Cut by spectral projections $1_{[0,L]}(\sup S(z_n))$. On the cut the image is bounded by $L$ and the complement's cost tends to zero for finite cost. Applying $x\le(1+\epsilon)fxf+(1+1/\epsilon)(1-f)x(1-f)$ gives the difficult additive direction. The paper recovers the operator weight by modular theory and assembles cuts on the supports.
CHECKED. For any extension, $f_i\omega f_i\to\omega$ in predual norm for $\omega\ge0$. Lower semicontinuity bounds the extended value at $\omega$ by the corner bound times $\omega(1)$. Once bounded, strong convergence follows by bimodularity. Scaling the corners into the closed sublevel forces $x$ into the domain. Conversely a normal weight's unit sublevel is the intersection of closed scalar sublevels.

## Limits

The corners themselves need not increase. Bounded monotone closure cannot replace sublevel closure. CITED modular existence theorem. The normality and modular criterion in the construction were not independently proved here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no immediate use seen. Bounds on a scalar field sector do not provide increasing projections in a base algebra or a bound on the omitted excitations.
