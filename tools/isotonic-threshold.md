---
name: Isotonic removal of narrow spectral gaps
does: Round contractions to random projections with trace cost paid only away from one spectrum plus a list displacement.
use_when: A contour bound diverges near eigenvalues and spectral ties must be handled equivariantly.
kind: comparison
field: Operator perturbation theory
status: proved
checked: CHECKED the gap clipping, list contraction and shared threshold change of variables by hand. Weighted resolvent constants not rederived.
source: https://hexagonmath.org/2612.09696v1 §4, regression, transfer and angle lemmas, with §5 for sharpness
found: 2026-12-29
---

## Statement

PROVED. Let $X,Y$ be self-adjoint contractions on a complex Hilbert space with $\operatorname{rank}(I+X),\operatorname{rank}(I+Y)\le M$, $M\ge1$. List their eigenvalues above $-1$ decreasingly with multiplicity, padded to $M$ by $-1$, as $\lambda_i,\beta_i$. Choose an increasing $C^1$ bijection $g:[-1,1]\to[0,1]$, $G=\max g'$, $0<\alpha<1/2$. For $x_i=g(\lambda_i)$ fit $x_i-\alpha(M+1-i)/(M+1)$ in least squares by a nonincreasing list. Divide that fit by $1-\alpha$ and clip to $[0,1]$. Replace the eigenvalues by this list, giving $F(X)$, zero on the rest. Do the same for $Y$.

With $E_X(s)=1_{[s,\infty)}(X)$, $b=\alpha/(2(M+1)G)$, $J=\{s\in[-1,1]:\mathrm{dist}(s,\sigma(X))\ge b\}$, for uniform $\tau\in(0,1)$,
$$\mathbb E\|E_{F(X)}(\tau)-E_{F(Y)}(\tau)\|_1
\le\frac{\int_J g'(s)\|E_X(s)-E_Y(s)\|_1ds+2\sum_i|g(\lambda_i)-g(\beta_i)|}{1-\alpha}.$$
The norm is trace norm. $F(2P-I)=P$ for projections of rank at most $M$.

## Why it works

CHECKED. The fit is order preserving by comparing coordinatewise minima and maxima, and sum preserving by constant variation. Thus it contracts $\ell^1$. At any strict drop the left fitted coordinate may decrease and the right increase, so the drop is at most the original gap minus $\alpha/(M+1)$. The last coordinate can always decrease. Interpolate the output against $x_i$, adding $(0,0)$, with flat margins of half that subtraction on either side of each retained gap. The slope is at most $1/(1-\alpha)$. Apply this same scalar interpolant after $g$ to both operators and change threshold variables. Its derivative vanishes off $J$. Correcting the second list costs the two $\ell^1$ terms.

PROVED application. For $X=P+R-I$ and $Y=P+S-I$, rank $r$ inputs, choose $M=2r$ and $g$ the normalized integral of $((1+\eta)^2-s^2)^{-1/2}$. Splitting $R-S=R(I-S)-(I-R)S$ assigns opposite endpoint weights to the two singular vectors. Taking $\eta=(\log r)^{-2}$ and $\alpha=1/\log r$ for large $r$ gives optimal leading Lipschitz cost $(2/\pi)\log r$ relative to $W_1$ for two atoms.

## Limits

The paper's discrete Hilbert transform example forces logarithmic loss even for equal weights in dimension at least $2r$. This rounds a spectrum and can erase genuine narrow gaps.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Test a proposed truncation on a band of $r$ nearly degenerate transfer modes. If $r$ grows with refinement, a uniform equivariant rounding argument for unrestricted pairs fails the logarithmic lower bound. No direct pressure estimate.
