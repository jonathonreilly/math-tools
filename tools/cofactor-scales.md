---
name: Harmonic projection over shifted Kähler metrics
does: Turn positive determinant mass into logarithmic growth of a cofactor integral.
use_when: A closed positive form can lose one eigenvalue and only a cumulative estimate over radii is plausible.
kind: multiscale
field: Kähler geometry
status: proved
checked: Codex checked the two Stokes pairings, the integrated variance bound and the logarithmic coefficient.
source: https://arxiv.org/pdf/2612.41072v1 §5, pp. 12–19, Proposition 5.1, Corollary 5.2 and Lemmas 5.3–5.5
found: 2026-12-26
---

## Statement

PROVED. Let $(M^n,g,\omega)$ be connected, complete, noncompact Kähler with nonnegative Ricci curvature, $n\ge2$ complex. For a smooth closed semipositive real $(1,1)$-form $\alpha$ order the eigenvalues $x_1\ge\cdots\ge x_n$ relative to $\omega$, put $\Lambda=(x_1\cdots x_{n-1})^{1/(n-1)}$, and fix any center. Then
\[
\liminf_{R\to\infty}\frac{\int_{B_R}\Lambda^n\,dV_g}{\log R}\ge c_n\int_M\alpha^n/n!
\]
with $c_n=n/[2(n-1)]$ for $n\ge3$ and some $c_2>0$. Thus finite top mass and exterior $x_n\ge\kappa(r)x_1$ with positive nonincreasing $\kappa$ and divergent $\int^\infty\kappa(r)\,dr/r$ imply zero determinant everywhere and $\alpha=0$ on that exterior. Indeed $\kappa\Lambda^n\le\det\alpha$ there, and layer cake on initial intervals transfers the cumulative lower bound.

## Why it works

PROVED. In metric $\eta$ use cofactor $A$ of $\alpha$, $f=\operatorname{tr} A/n$ and harmonic projection $\Pi$ on a relatively compact ball. For compact test Hessians $H=dd^c\phi$, Stokes applied to $\alpha^{n-1}\wedge H$ and $\eta^{n-2}\wedge H^2$ gives $\int A:H=0$ and $\|H\|_2=\|\operatorname{tr}H\|_2$. Duality on the closure of traces gives $\|f-\Pi f\|_2^2\le(n-1)\|A-fI\|_2^2/n$. In dimension two subtracting this error leaves the determinant. Sum projection norms on dyadic balls using harmonic mean-value estimates.

For $n\ge3$ set $\eta=\alpha+\epsilon\omega$, $P=\prod(x_i+\epsilon)$ and $E=P|A-fI|^2$. Then $Pf^2\to\prod x_i$. CHECKED. Write $m=n-1$, $s=x_n$, $q=\prod_{i=1}^m\frac{x_i}{x_i+\epsilon}$ (product of ratios), $w=\epsilon/(s+\epsilon)$ and $b=(s/x_1,\ldots,s/x_m,1)$ when $\Lambda>0$. Subtracting the mean gives $E/\epsilon=\Lambda^m qw\sum_i(b_i-\bar b)^2$. With $\sigma=\sum_{i\le m}b_i$, the sum times $n$ is at most $m+(n-3)\sigma$ since $\sum_{i\le m}b_i^2\le\min(\sigma,\sigma^2)$. Use $qw\sigma\le-\epsilon q'$ and $q\le(\Lambda/(\Lambda+\epsilon))^m$. Integration by parts yields $\int E\,d\epsilon/\epsilon\le2\Lambda^n/n$. For $\Lambda=0$ all cofactors vanish.

PROVED. On a fixed interior set the squared harmonic remainder is at most $C\epsilon^{-n}R^{-1}\int_{B_R}\Lambda^n$ by cutoff energy, comparison back to $g$ and dyadic Poincaré (CITED). Along a finite-liminf sequence this vanishes uniformly for $R^{-1/n+\delta}\le\epsilon\le R^{-\delta}$, $0<\delta<1/(2n)$. Integrate the projection inequality after moving that remainder to the left. The log length divided by $\log R$ tends to $1/n$ as $\delta\downarrow0$, giving $(1/n)/[(n-1)2/n^2]=c_n$.

## Limits

The scale integral fails at $n=2$ for spectrum $(1,0)$. A cumulative mass bound need not hold on each annulus. I did not audit the radial examples or all global geometric estimates.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, direct curvature substitution failed. A Lie-algebra-valued field strength is neither a scalar semipositive form nor ordinarily closed in a general gauge. Taking the fundamental trace on SU(2) gives zero. An alternative would need a new positive scalar tensor with both cancellation identities.
