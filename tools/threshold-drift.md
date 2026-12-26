---
name: A cutoff-independent margin from opposing linear and quadratic bounds
does: Force a uniform tail bound for a two-sided recursion without uniqueness of its distributional fixed point.
use_when: A marginal fixed point is impossible at each finite cutoff but strictness might vanish as the cutoff grows.
kind: multiscale
field: Probability on trees
status: proved
checked: Codex derived the threshold equations, cap boundary condition and finite-window constants. Lean 4.37.1 checked the final comparison with relative error.
source: https://arxiv.org/pdf/2612.40658#page=13 §5.3, Lemma 5.3, Eqs. (5.6)–(5.12), pp. 13–15
found: 2026-12-26
---

## Statement

**PROVED.** Fix \(1<c_0\le c\le c_1<\infty\) and integer \(K\ge2\). Let \(X\) be supported on \([-K,K]\). Take independent copies, independently stopped at \(N\sim\mathrm{Poisson}(c)\). For \(N\ge1\) write \(a,b\) for the top two, counting ties, \(b=-\infty\) if necessary. Assume \(X\) has the law of \(1-K\) for the empty draw and \(\min(K,1+a,-b)\) otherwise, mixed according to \(N\). Then \(E X_+\) is bounded above and \(\Pr(X>3/2)\) bounded away from zero by constants depending only on the interval.

## Why it works

Choose \(0<\theta<1/2\) avoiding all atoms at integer translates of \(\pm\theta\). Set \(\lambda=\log c,\ s_j=c\Pr(X\ge j+\theta)\) for \(j\ge0\), \(r_j=c\Pr(X\ge-j-\theta)\) for \(j\ge1\), \(q(s)=(1+s)e^{-s}\). **CHECKED.** A positive threshold requires exactly one child above its predecessor and no other above its negative. The negative threshold permits at most one high child but excludes the all-low event until the cap. Poisson thinning gives
\[
 s_j=s_{j-1}e^{\lambda-r_j},\qquad
 q(s_j)=r_j/c+e^{-r_{j+1}}\ (j<K-1),\qquad
 q(s_{K-1})=r_{K-1}/c
\]
for \(1\le j\le K-1\). Repeated one-child events give \(s_1>0\). Monotonicity implies \(r_1\ge\lambda\). Since \(q(s_j)\le r_j/c+e^{-r_j}\) and the latter function is stationary at \(\lambda\), Taylor and integration of \(s e^{-s}\) give
\((\lambda-s_j)_+\le(c/\lambda)(r_j-\lambda)^2\).
Equality \(r_1=\lambda\) forces \(s_0=s_1=\lambda\), then equality propagates, contradicting the terminal equation.

Put \(\delta=r_1-\lambda>0\), choose fixed \(J\ge2\) with \(J\log c_0>1\), and take \(K>J\). Using \(|q'|\le1\) and \(s_j\le\lambda+\delta\) gives \(r_J-\lambda\le B_J\delta\), where \(B_1=1,\ B_{i+1}=e^{c_1}(1+B_i)\). Thus
\[
 \frac{J\log c_0-1}{1+Jc_1}\delta
 \le\lambda-(\lambda+\delta)e^{-J\delta}
 \le\lambda-s_J\le\frac{c_1 B_J^2}{\log c_0}\delta^2 .
\]
Divide to get a uniform lower bound \(\kappa\) on \(\delta\). Sum \(s_j/c\le e^{-j\kappa}\) to bound the mean by \(1/2+(1-e^{-\kappa})^{-1}\), using \(J\) instead for \(K\le J\). Three one-child steps give the lower probability bound \((ce^{-c})^3\log(c)/c\).

## Limits

The constants deteriorate as \(c_0\downarrow1\). This uses the terminal equation only for strictness and a **fixed** number of other steps for uniformity. A positive additive error in the quadratic bound can reopen a small-margin branch. No uniqueness, integrality of \(X\), or limit interchange is required here. The random graph to tree approximation is separate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open for the pressure crossover. Look for two observables from the same Wilson rectangles, one controlling a stationary upper envelope and the other paying a linear cost over a fixed number of coupling increments. Test the linear coefficient and the order of the remainder on weak U(1) first. The Poisson law has no automatic Wilson analogue. See the error test in the survey.
