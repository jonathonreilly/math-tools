---
name: Upgrading weak convergence by a localized right inverse
does: Gives total variation convergence from a scaled Hessian bound and almost-sure rank of a limiting Jacobian.
use_when: Derivatives may degenerate on small sets and inverse moments are unavailable.
kind: comparison
field: Probability and harmonic analysis
status: proved
checked: CHECKED by Codex by tracking both scale factors in integration by parts and the order of limits.
source: https://hexagonmath.org/2612.08185v1, Section Local fields and total variation, first lemma
found: 2026-12-26
---

## Statement

PROVED. Let $U$ have fixed smooth probability density $\rho$ on the flat two-torus with Haar probability $du$. Let $H_n:\mathbb T^2\to\mathbb R^d$ be smooth, $1\le d\le2$, $k_n\ge1$, and $A_n=DH_n/k_n$. Assume
\[
\sup_n\int\|D^2H_n\|/k_n^2\,du<\infty,\qquad
H_n(U)\Rightarrow P,\quad A_n(U)\Rightarrow A.
\]
If $P$ is absolutely continuous and $A$ has full row rank almost surely, then $\mathrm{TV}(\mathrm{Law}(H_n(U)),P)\to0$. Separate weak convergences suffice.

## Why it works

Cut off to a compact part of the full-rank set by smooth $0\le\chi\le1$ with $E(1-\chi(A))<\epsilon$. Extend $B(M)=\chi(M)M^\top(MM^\top)^{-1}$ by zero. Then $MB(M)=\chi(M)I$ and $B,DB$ are bounded. For a smooth test of norm at most one translate its argument by $tv$ and integrate by parts using $B(A_n)v/k_n$. CHECKED the density term costs $O(|v|/k_n)$ and differentiating $A_n$ costs $O(|v|\int\|D^2H_n\|/k_n^2)$. The discarded part costs at most $2E(1-\chi(A_n))$. Average translations in a ball of radius $r$. At fixed radius weak convergence of the smoothed densities gives pointwise convergence and CITED Scheffé gives $L^1$. Send $r$ to zero before $\epsilon$.

## Limits

The constants depend on the cutoff. This yields no uniform rate or joint total variation conclusion for other observables. No arithmetic conjecture is needed for this lemma. I did not check the nodal-domain application.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED possible test for finite blocks of smeared fields if one can condition on two smooth coordinates with a common density. First check the scaled second derivative and lower rank in law. This cannot by itself control a number of modes growing with the cutoff.
