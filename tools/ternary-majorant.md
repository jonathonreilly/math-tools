---
name: Three-point interpolation after removing real characters
does: Bound a random matrix exponential off the binary quotient with the sharp scalar ternary factor.
use_when: Centering and a second moment bound are available for each matrix coefficient but the matrices need not commute.
kind: bound
field: Noncommutative probability
status: proved
checked: Codex · derived the interpolation remainder, second moment and finite net bound
source: https://hexagonmath.org/2612.09397v1 §5, scalar inequality and two estimates on irreducible representations
found: 2026-12-29
---

## Statement

PROVED · Let $X_i$ be independent centered Hermitian contractions of size $D$ such that $E(v^*X_i v)^2\le1/2$ for every unit $v$. For $k\ge1$ terms and $\alpha\ge0$,
$$E\operatorname{tr}\exp(2\alpha\sum_i(X_i-I))\le D e^{4\alpha}(1+2k)^{2D}[(1+2e^{-3\alpha})/3]^k.$$
The hypotheses hold for $X_i=\Re(e^{i\theta}(a_i U_i+(1-a_i)U_i^*))$, operator real part, $0\le a_i\le1$, with independent uniform group images in an irreducible finite-group representation other than a real one-dimensional character.

## Why it works

CHECKED · Majorize $f(x)=e^{2\alpha(x-1)}$ by the quadratic matching value and slope at $-1/2$ and value at $1$. The remainder has sign $(x+1/2)^2(x-1)$ and the quadratic coefficient is nonnegative. A centered scalar with second moment at most $1/2$ is thus bounded in expectation by the two-atom extremizer at $1,-1/2$ with masses $1/3,2/3$. Apply independently at a fixed vector. A $1/k$-net of the complex sphere has size at most $(1+2k)^{2D}$ and misses the top Rayleigh quotient of the average by at most $2/k$. This costs $e^{4\alpha}$.

CITED · Schur averaging gives $E|v^*U_iv|^2=1/D$ for $D\ge2$. For nonreal characters the mean square without conjugation is zero, giving real-part variance $1/2$. Convexity handles the mixture.

## Limits

Large $D$ can exhaust the gain. The paper instead uses an operator second moment in that range. A real sign character can have variance one.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Failed for a raw link with fixed exterior. Haar SU(2) has no nontrivial real characters. A Haar draw in U(1) also passes the nonreal-character bound, so this alone cannot discriminate.
- CHECKED · In four dimensions choose the other links equal to the identity. The six plaquettes through the link tilt Haar measure by $\exp(6\beta c)$ with $c=\Re\operatorname{tr}U/2$. At phase zero in the fundamental representation the Hermitian part is $cI$. Under Haar, $Ec=0$ and $Ec^2=1/4$ by symmetry of the four coordinates of a unit quaternion. For every $\beta>0$ pair $U$ with $-U$. The signed first moment has numerator proportional to the strictly positive integral of $c\sinh(6\beta c)$. Also $Ec^2\to1$ by concentration at $c=1$. This rules out the uniform conditional hypotheses, including on a neighborhood by continuity.
