---
name: Two-sided moment test for conformally weighted chords
does: Convert a critical variational inequality into a sharp lower bound on normalized mass by comparing a transform with a barycentric average.
use_when: A distance function has a radial first variation but no smooth family of balanced coordinate maps.
kind: bound
field: Metric Sobolev inequalities
status: proved
checked: CHECKED by Codex by recomputing the exponent matching, scalar differential inequality, tangent scaling and variance factor. Moment bootstrapping and the coarea proof were not independently verified.
source: [Normalization and admissible powers](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/05-minimizer.tex) · [Distribution comparison and tangent density](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/06-chords.tex) · [Opposite averaged chord bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/07-conclusion.tex)
found: 2026-12-22
---

## Statement

PROVED · A sufficient set of hypotheses extracted from the proof is as follows. Let $Y$ be compact CAT(0), $\mu$ a finite nonzero measure with countably many disjoint bi-Lipschitz Euclidean $n$-charts covering it almost everywhere, $n>2$. Chart densities are at least the metric Jacobian, with positive definite metric differential almost everywhere. Suppose a Hilbert Sobolev calculus with chart gradient $D$ satisfies the [radial inequality](radial-sweep.md) for all poles and nonnegative Sobolev tests, and $|Dr|\le1$ for distances $r$. Put $\beta=1/(n-2)$, $p=2n\beta$, $Q(u)=4\beta\int|Du|^2+n\int u^2$. Suppose $v\ge0$ minimizes $Q(u)/\|u\|_p^2$, $Q(v)=nW$, $W=\int v^p>0$. Require all positive finite moments, $\int v^k|Dv|^2<\infty$ for $k\ge0$, and the Sobolev chain rule and membership for the $C^1$ composites of bounded $r$ and $v$ below with polynomial growth of values and derivatives. Then $W\ge s_n=|S^n|$.

## Why it works

Write $\nu=v^p\mu/W$. At a pole $y$ with $\kappa=v(y)^\beta>0$ set $s=\kappa rv^\beta$, $L_y=\int s^2d\nu$, $J(a)=\int(1+as^2)^{-n}d\nu$. Use $\xi=\kappa(v^{1+\beta}Dr+\beta rv^\beta Dv)$ in place of formally differentiating $s$ at zero.

1. For $a>0$ put $q=(n-2)/2$, $w(t)=(1+at^2)^{-q}$. Minimality with $vw(s)$ and the Euler equation $Q(v,\psi)=n\int v^{p-1}\psi$ with $vw(s)^2$ give $nWJ^{(n-2)/n}\le n\int v^p w^2+4\beta\int w'^2|\xi|^2$.
2. Complete the radial square $(\sqrt{1-|Dr|^2}-r/2)^2$. The resulting left side is $\int(ng|Dr|^2+rDr\cdot Dg)$ and the right side $n\int r^2g/4$. Take $g=\kappa^2v^{2+2\beta}f(s)$ and add the Euler equation divided by $4\beta$ with $\psi=\beta\kappa^2r^2v^{1+2\beta}f(s)$. Since $v\psi=\beta r^2g$ and $1+2\beta=n\beta$, this gives
$$
\int(nf+sf')|\xi|^2\le (n/4)\int s^2 f(s)v^p .
$$
3. Solve $nf+tf'=w'^2$ with $f(t)=\int_0^1\tau^{n-1}w'(\tau t)^2d\tau$. It is nonnegative and bounded with bounded derivative. Integrating the derivative of $u^q/(1+as^2u)^{2q}$ shows $w(s)^2+\beta s^2f(s)=q\int_0^1u^{q-1}(1+as^2u)^{-n}du$. Thus $J^{(n-2)/n}\le G=q\int_0^1 J(au)u^{q-1}du$.
4. CHECKED · $aG'=q(J-G)$, so $h=G^{-1/q}$ satisfies $ah'\ge h-1$. The slope $(h-1)/a$ increases from $2L_y$ since $J'(0)=-nL_y$. Hence $J(a)\le(1+2aL_y)^{-n/2}$. Blow up one chart by $a^{-1/2}$ at a Lebesgue point. Fatou along a subsequence realizing the liminf gives $\liminf a^{n/2}J\ge s_n/(2^nW)$ since $v(y)^p$ cancels $v(y)^{-2n\beta}$ and $\int_{\mathbb R^n}(1+|x|^2)^{-n}dx=s_n/2^n$. Thus $L_y\le2(W/s_n)^{2/n}$ almost surely.
5. PROVED · Let $d\rho=v^{p+2\beta}d\mu$, $B=\rho(Y)$, $I(y)=\int r^2d\rho$. In the original radial inequality take $g=v^p$. Pair the unit vector $(\sqrt{1-|Dr|^2},Dr)$ with $(v^{1+\beta},-2\beta v^\beta Dv)$, factoring out $rv^{p/2+\beta}$. The integrated squared norm of the second vector is $B$ by Euler with $v^{1+2\beta}$. Cauchy gives $W^2\le BI(y)$ for **every** pole. At the minimizer $o$ of $I$, CAT(0) convexity gives $I(y)\ge I(o)+Bd(o,y)^2$. Consequently $\int L_y d\nu=W^{-2}\int I\,d\rho\ge2$. Compare with step 4.

## Limits

A mere critical point loses step 1. A barycenter outside the full-measure set of good chart points is allowed only because step 5 uses all poles. For the paper's smaller-than-spherical cycle the constant test forces $W<s_n$ and gives the contradiction. The existence of such a minimizer requires a separate compactness argument.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. The sign of squared-distance convexity and the critical normalization would both have to be justified. A distribution concentrated at zero with a positive second moment elsewhere also violates the transform bound at infinity.
- ARGUED · Sharp filling rigidity in singular spaces is a natural target. Track equality in the tangent density and variance bounds first. Neither alone identifies a filling.
