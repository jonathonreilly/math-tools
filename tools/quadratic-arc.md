---
name: Quadratic fitting of arc endpoints and their width response
does: Replace two nonlinear arc profiles by fitted curvatures whose ordering bounds isolated matches.
use_when: Return arcs are graphs over a common coordinate but their heights and endpoint velocities vary together.
kind: comparison
field: Planar dynamics
status: proved
checked: CHECKED by Codex — transport inversion, the integrating factor and the quintic sign split by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/two-limit-cycles-for-quintic-lienard-systems-September-24-2026/two-limit-cycles-for-quintic-lienard-systems-September-24-2026.pdf §§2–6, Global quadratic fit and A strict third derivative
found: 2026-12-27
---

## Statement

PROVED. For a real smooth profile $\phi$ on $(0,\infty)$ take the solution of $du/dy=\phi(u)-y$ peaking at $u=t$ when $y=\phi(t)$. For $0<h<t$ let $y_<,y_>$ be its two crossings of $h$, $r=(y_>-y_<)/2$ and $M=(y_>+y_<)/2-\phi(h)$. At fixed $h$ the peak parametrizes all $r>0$ increasingly. Define $H(\lambda,\kappa,r)$ by the same rule at base zero for the entire profile $\lambda u+\kappa u^2/2$.

For each $r>0$, $(\lambda,\kappa)\mapsto(H,H_r)$ is a smooth diffeomorphism onto $(-r,r)\times(-1,1)$ with positive entries and positive determinant of its Jacobian. Fit $(M,M_r)$ this way. Then $\kappa$ lies between the extrema of $\phi''$ on $[h,t]$, strictly if nonconstant. If $\phi'''>0$ everywhere then $\lambda<\phi'(h)$ and $\kappa_r>0$. Reverse both signs for $\phi'''<0$. If $((\phi'(u)-d)/u)'>0$ everywhere for a constant $d$, then $\lambda-h\kappa<d$, with reversed conclusion for negative derivative.

## Why it works

PROVED. Compare an arc to a fixed-curvature reference of the same running angle $\theta=\operatorname{arctanh}(M/r)$. At outward width $s$ the slope error satisfies $E'+aE=-s(\phi''(h(s))-\kappa)\operatorname{sech}^2\theta$, $a>0$, $E(0)=0$. Its sign controls the drift of the reference peak label. Under $\phi'''>0$ the forcing can change from negative to positive only once. The fit matches both the final angle and the integral of $\sinh(2\theta)/s$, ruling out a nonconstant monotone drift. Thus $E(r)=\phi'(h)-\lambda>0$.

CHECKED. Put $(P,Q)=(H_\lambda,H_\kappa)$, $(R,S)=(P_r,Q_r)$, $G=PS-QR$ and $D=\partial_h-r\partial_r/(r^2-M^2)$. Subtracting the two fixed-peak transports gives a system with those two rows, unknowns $(D\lambda-\kappa,D\kappa)$ and right side $(\lambda-\phi'(h),0)$. Hence $D\kappa=-R(\lambda-\phi')/G$. The hard model sign in §4 is $\partial_r(R/G)\le0$ at fixed model parameters. With $P\lambda_r+Q\kappa_r=0$ it propagates the small-width sign of $\kappa_r$ outward.

The conditional velocity $V(r,M,\kappa)=H_r$ after fitting $M$ has $V_\kappa=G/P>0$. For two profiles their midpoint difference satisfies $\Delta'=A\Delta+B(\kappa_+-\kappa_-)$ with $B>0$ by integrating partial derivatives. If the curvature difference is nondecreasing, a positive integrating factor gives at most two isolated zeros.

## Limits

Passage to $h=0$ needs transverse endpoints and interior limiting data. Strict signs may become weak. I did not rederive global properness of the fit or the Riccati sign analysis in §4.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. The comparison needs a scalar arc equation and the positive conditional derivative. Ordering two partition functions supplies neither.
- Liénard cycle counts beyond degree five (2026-12-27) · ARGUED · Test the number of sign changes of the odd part after $u=x^2/2$. For degree five write it as $e\sqrt u+cu^{3/2}+au^{5/2}$ with $a\ge0$ by reflection. For $e\ge0,c<0$ its third derivative is positive. For $e<0$ use curvature if $c\ge0$ and the intercept if $c<0$. A septic with two changes of curvature forcing defeats the one-crossing argument.
