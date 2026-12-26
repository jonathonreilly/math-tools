---
name: Sharp truncated exponential bound under a zero-sum constraint
does: Bounds a nonlinear expectation over arbitrarily many independent exponential variables by a single sharp constant below two.
use_when: A moment test has a supporting linear form with zero coefficient sum and the dimension is unbounded.
kind: bound
field: Probability and singularity theory
status: proved
checked: Reader checked the conditional integration by parts, split-direction Hessian, limiting scalar optimization and rational bound. The geometric moment input was not checked.
source: §4, uniform exponential expectation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/04-jet-interiority.tex#L382-L751) | §4, interior point https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/04-jet-interiority.tex#L752-L798)
found: 2026-12-26
---

## Statement

PROVED · For independent mean-one exponential variables \(X_i\), real \(a_i\) summing to zero, \(u=4/3\), and \(g(y)=1\) for \(y\le0\), \(g(y)=(1+y)e^{-y}\) otherwise,
\[
\sup_{N\ge1,\ a\in\mathbb R^N,\ \sum a_i=0}
\frac{e^u}{u}\mathbb E g(u+a\cdot X)
=\frac34 e^{4/3}-\frac e3<\frac{3879}{2000}<2.
\]
If a random \(B\ge a\cdot X\) has finite \(H=\mathbb E e^{-B}\) and \(\mathbb E[(1+B)e^{-B}]\ge-\eta H\), then \((1-\eta/u)H\) is at most this sharp constant. Indeed the maximum of \((1+(1+b)/u)e^{-b}\) over \(b\ge v\) is \(e^u g(u+v)/u\).

## Why it works

PROVED · Minimize the expectation of \(1-g\) instead. Its a.e. second derivative is \(k(y)=(1-y)e^{-y}1_{y>0}\). For full-support log-concave \(Z\) independent of a fresh exponential \(E\), the function \(\mathbb E k(Z+cE)\) crosses zero at most once, from positive to negative. First compare translated densities by subtracting their likelihood ratio at \(y=1\). Equality at a zero would force an exponential tail there, whose integral against \(k\) is strictly positive. Repeat using the densities of \(cE\) on either half-line.

CHECKED · At a nonzero constrained extremum put \(Y=u+a\cdot X\). Conditional on \(X_i+X_j=s\), the first variable is uniform on \([0,s]\). Integrating with \(x(s-x)\) gives
\[
0=(a_i-a_j)\mathbb E[X_iX_j k(Y)].
\]
Size bias adds \(a_iE'+a_jE''\) to \(Y\). Three distinct coefficients give two zeros for one crossing function. Two copies of the higher coefficient would have splitting second derivative \(2\mathbb E[X_iX_j k(Y)]<0\), since the high-low pair gives zero. Thus the high value occurs once.

PROVED · Escape to infinity in fixed dimension is bounded by \(e^u(1-e^{-1})/u\) via the log-concave mean half-space bound. Append zeros to pass to the dimension supremum. The only remaining maximizing shapes are \((t,-t/(N-1),\ldots)\), giving \(u+t(X_1-1)\) in the limit for bounded convergent \(t\), and the same escape bound if \(t\to\infty\).

CHECKED · On \([0,u]\) the scalar derivative has sign \(t(-t^2+ut+u-1)\). Above \(u\) minimize \(e^{-1+u/t}t^2/(1+t)^2\), whose log derivative has numerator \((2-u)t-u\) over \(t^2(1+t)\). Thus \(t=2\) is sharp. Taylor lower sum through degree six for \(e\), and degree eight plus the geometric remainder of ratio \(2/15\) for \(e^{4/3}\), give \(e>1359/500,\ e^{4/3}<1897/500\).

## Limits

ARGUED · The moment criterion gives a contradiction to \(H\ge2\) only if \(1-\eta/u>C_*/2\), with \(C_*\) the displayed sharp value. Exact exponential size bias and independence enter twice.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a diagnostic for a proposed Gaussian block estimate. Independent normalized squared complex Gaussian modes are exponentials. Test whether the interacting correction admits a zero-sum supporting plane and the displayed moment bound uniformly after gauge and zero modes are handled. The free abelian calculation also passes the probability lemma, so a nonabelian input must supply the moment inequality or a strict improvement. No Wilson reduction is known here.
