---
name: Abel contours and reduction of weighted quartic periods
does: Pass a collapsing Legendre contour to an interior limit and reduce differentiated periods to six rational forms.
use_when: A spectral generating function has real slits while four kernel branch points approach the unit circle.
kind: algebraic
field: Mathematical physics
status: proved
checked: CHECKED by Codex for contour separation, the coefficient identity and the reduction induction.
source: https://arxiv.org/pdf/2612.40902v1 §3, (3.14)–(3.26), Appendix B.4.4 Lemma 4, PDF pp. 24–26 and 58–59
found: 2026-12-26
---

## Statement

PROVED, scalar part. Let $Z=\cos\theta$, $0<\theta<\pi$, and $A(u)=\sum_{\ell\ge0}a_\ell u^{2\ell}$ holomorphic on the plane slit along $(-\infty,-1]\cup[1,\infty)$. Suppose $A$ is a finite sum of rational functions with poles only at $0,\pm1,\infty$ times single-valued branches there of iterated integrals of $du/u,du/(1-u),du/(1+u)$, regular as a sum at zero. Use words regular at zero with the same property for their derivative tails. Then the Abel limit of $\sum a_\ell\rho^\ell P_\ell(Z)$ for Legendre polynomials, and every fixed $Z$-derivative, is locally smooth in the interior. Each is a finite combination of periods on $Y^2=P=1-2Zu^2+u^4$ of
\[
 H(u)\,{du\over Y}\left\{1,u,u^2,1/u,1/(u-1),1/(u+1)\right\}
\]
with $H$ among the words or their tails, including the empty word.

## Why it works

CHECKED. For $\sqrt\rho<|u|<1$ integrate $A(u)u\,du/(2\pi i\sqrt{u^4-2Z\rho u^2+\rho^2})$ around the circle, root asymptotic to $u^2$. The generating series in $\rho/u^2$ selects precisely the required terms. Near $\theta_0$, replace the circle by radius $1+\delta(\sin^2\phi-\tfrac12\sin^2(\theta_0/2))$, $0<\delta<1$, at angle $\phi$. It lies inside the real slits and outside the four branch points in their directions. Cut radially from zero to the roots and lift on the exterior sheet. Compact separation allows the limit and derivatives on this fixed contour.

For $RH\,du/Y^{2k+1}$ with $k>0$, subtract $d(TH/Y^{2k-1})$, solving $-(2k-1)P'T/2=R\bmod P$. This works since $P$ has simple roots disjoint from the poles. The remaining denominator loses a factor $P$. At $k=0$ subtract $d(TYH)$, which acts on the same word by $PT'+P'T/2$. For pole order $j>1$ at $a$, use $T=(u-a)^{1-j}$ with leading coefficient $(1-j)P(a)$. For degree $m\ge3$ use $T=u^{m-3}$ with coefficient $m-1$. Derivatives of $H$ shorten the word, so induction terminates.

## Limits

Endpoint collisions break the fixed contour. No uniformity in the derivative order or resummation of the physical expansion. I did not audit the radial recurrence or its exceptional low modes.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. A group-identity trace samples an endpoint, exactly where the contour margin collapses. Test any proposed smeared angular use by tracking that margin as the smearing is removed.
