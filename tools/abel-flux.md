---
name: Abel limits for rational telescoping certificates
does: Turn a discrete divergence with coordinate denominators into equality of weighted boundary values.
use_when: An auxiliary series has divergent derivatives at the corner but a smooth integral representation.
kind: algebraic
field: Hypergeometric summation
status: proved
checked: CHECKED by Codex by reindexing and computing the integral multiplier
source: https://hexagonmath.org/2612.09505v2 §§8.2–8.4, pp. 23–25, Lemma 8.2
found: 2026-12-29
---

## Statement

PROVED in the displayed two-variable case. CHECKED generalization. For fixed \(k\), write \(F_j(z,w)=\sum_{x,y\ge0}g_j(x,y)z^x w^y\), \(j=k,k+1\), absolutely convergent in the open bidisc. Suppose
\[
 Q_{k+1}g_{k+1}-Q_kg_k=\Delta_x H+\Delta_y K,\quad
 H=\frac{x L(x,y)g_k}{(y+a)^s},\quad K=\frac{y M(x,y)g_k}{(x+b)^t}
\]
pointwise, with forward differences, \(a,b>0\), positive integers \(s,t\), and polynomial weights \(Q_j,L,M\) in the indices. Suppose all Euler derivatives up to the maximum total degree of \(Q_j,xL,yM\) extend continuously to the real closed square. Then \(Q_j(z\partial_z,w\partial_w)F_j(1,1)\) is the same for both indices, with differentiation before evaluation.

## Why it works

Sum with \(r^{x+y}\), \(0<r<1\). Both lower fluxes vanish. Each difference contributes \(r^{-1}-1\) times the corresponding flux sum. For H apply the numerator Euler operators to the integral of \(F_k(r,rv)\) against \(v^{a-1}(-\log v)^{s-1}dv/(s-1)!\) (use separate variables before setting them equal). Substitution \(v=e^{-u}\) gives the multiplier \((a+y)^{-s}\) and mass \(a^{-s}\). K reverses the roles. Thus bounded derivatives kill both fluxes. Sun realizes F as an average of a smooth function of two signed beta products times square roots of z and w. Euler differentiation preserves boundedness in those square roots.

## Limits

Only an Abel value follows. Ordinary convergence and any large-k evaluation need separate arguments. No uniformity in k required. I did not verify the large polynomial certificate or the other series.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. A spin expansion would first need a divergence certificate and bounded boundary derivatives uniformly as the cutoff grows. A singularity of order \(1/(1-r)\) in either flux kills this test. Untested.
