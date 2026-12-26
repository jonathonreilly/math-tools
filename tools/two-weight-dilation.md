---
name: One-sided fractional Hardy bound by swapping the dilated weight
does: Keep the full dilation constant for mixed norms with two decreasing weights and one free endpoint.
use_when: The two factors in a nonlocal energy see different weights and dilating the whole domain creates boundary terms.
kind: bound
field: Functional inequalities
status: proved
checked: Codex checked both changes of variables, strictness and integrability of the constant
source: https://arxiv.org/pdf/2612.40228v1 Lemma 2.1 pp. 4–6 and Lemma 3.1 pp. 6–8
found: 2026-12-26
---

## Statement

PROVED · Let \(0<s<1,\ 1<q\le p<\infty,\ \alpha,\beta\ge0,\ \kappa=sq-\alpha-\beta q/p>1\), and \(\eta=(\kappa-1)/q\). On \(I=(0,L)\), \(0<L\le\infty\), let \(\mu,\nu\) be bounded, positive, measurable and nonincreasing. For measurable \(f\) with \(M=\int_I |f|^q\mu\nu^{q/p}x^{-\kappa}dx<\infty\),
\[
 \int_I\mu(x)x^\alpha
 \left(\int_I\frac{|f(x)-f(y)|^p\,\nu(y)y^\beta}{|x-y|^{1+sp}}dy\right)^{q/p}dx
 \ \ge\
 M\left(\int_0^\infty\frac{t^\beta|1-t^\eta|^p}{|1-t|^{1+sp}}dt\right)^{q/p}.
\]
Strict for \(M>0\). No condition at \(L\).

## Why it works

Put \(y=tx\). On \(I_t=(0,\min(L,L/t))\) write \(N_t\) for the \(L^q\) norm with density \(\mu(x)\nu(tx)^{q/p}x^{-\kappa}\). Minkowski in \(L^{p/q}(t^\beta|1-t|^{-1-sp}dt)\) bounds the left side raised to \(p/q\) below by the integral of \(N_t(f-f(t\cdot))^p\) in that measure.

CHECKED · For \(t<1\), \(N_t(f)^q\ge M\). Substitution \(v=tx\) moves the dilation to \(\mu(v/t)\), giving \(N_t(f(t\cdot))^q\le t^{\kappa-1}M\). Both comparisons reverse for \(t>1\) since now \(v\) fills the interval. Reverse triangle gives the integrand. Equality forces \(f(tx)=t^\eta f(x)\) for a fixed \(0<t<1\) by strict convexity. Iteration and monotonicity bound the mass on \((0,R)\) by that on \((0,t^nR)\), tending to zero.

## Limits

CHECKED · At one the exponent is \(p-1-sp>-1\), at infinity \(\beta+p\eta-1-sp=-1-p(\alpha+1)/q\). At \(\kappa=1\) the constant vanishes. The mixed-norm exchange needs \(p\ge q\). I did not verify all sharpness sequences on unbounded domains.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Try only on a scalar variation along a physical-scale collar. Test on constant boundary data first. With nonzero trace at the singular end the Hardy mass is infinite, and without an independently controlled vanishing mode the lemma cannot bound the bulk subtraction. Open for pinned fluctuations only.
