---
name: Four-weight interpolation of diagonal forms
does: Deduce a tilted logarithmic-mean comparison from four endpoint comparisons without intertwining the maps.
use_when: Two multiplication orders and two scalar variance bounds are available in spectral coordinates.
kind: comparison
field: Quantum entropy inequalities
status: proved
checked: CHECKED here by deriving the auxiliary weight, differentiating the parametrization and verifying the minimum including opposite arguments
source: [Family 273, §3, four-weight interpolation and Stieltjes representation, applied in §5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-photon-number-inequality-September-24-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. On coordinate Hilbert spaces $H_j$ ($0\le j\le k$) assign each coordinate its own $(m,x,y)\in(0,\infty)\times\mathbb R^2$. Use linear $L_i:\mathcal T\subset H_0\to H_i$ and $w_i>0$. Each source test uses finitely many tuples and the linear space $\mathcal T$ is closed under all scalar multipliers of the tuple. Call a weight $W$ admissible if
\[
 \sum_\alpha W_{0\alpha}|Z_\alpha|^2\ge
 \sum_{i=1}^k w_i\sum_\alpha W_{i\alpha}|(L_iZ)_\alpha|^2\qquad(Z\in\mathcal T).
\]
Write $f(t)=t/\sinh t$, $b(t)=t\coth t$, both one at zero. If $mf(x)e^{\pm x}$ and $mf(y)e^{\pm y}$ are all admissible, so is $mf(x)f(y)/f(x+y)$.

## Why it works

Admissible weights survive positive sums, limits (Fatou on output) and parallel sums $\min_{u+v=z}X|u|^2+Y|v|^2$ as a coefficient of $|z|^2$. Apply maps to source minimizers, then minimize freely on outputs. Averaging reciprocals along arithmetic segments and inverting gives the logarithmic mean $\ell(X,Y)$. Averaging harmonic means gives $XY/\ell(X,Y)$. The two endpoint pairs thus supply $m,ms,mt$ for $s=f(x)^2,t=f(y)^2$.

PROVED analytic hinge. $B(f(x)^2)=b(x)$ for $x\ge0$ has $-B'(r)=c+\int_0^\infty(r+v)^{-1}d\nu(v)$ with $c,\nu\ge0$ and $\int(1+v)^{-1}d\nu<\infty$. The paper inverts $\sin u/u=r^{-1/2}$ in the fourth quadrant of the image, obtaining $\Im(u\cot u)<0$ for upper-half-plane $r$. Apply the half-plane representation first to $-B$, then to $-1/(rG)$ with $G=(B-1)/(1-r)$. Differentiation gives $-2B'=1/r+1/(rG)$. Consequently
$E=m/(2\int_0^1 -B'(\theta s+(1-\theta)t)\,d\theta)$
is admissible by parallel sums of positive combinations of $m,ms,mt$.

CHECKED. Apply the $x$ weights to $z\mp p$, the $y$ weights to $z\pm p$, each with factor $1/4$, and add $E|p|^2$. For $a=b(x)+b(y)$ the minimizing $p=(x-y)z/(a+2E/m)$ leaves coefficient $m(a-(x-y)^2/(a+2E/m))/2$. Since $b(x)^2=s+x^2$, $(a+2E/m)(b(x)-b(y))=x^2-y^2$. Hyperbolic addition gives the target. Continuity covers coincidences, in particular $y=-x$ gives $ms$.

## Limits

Source multiplier closure is crucial. No multiplication rule for admissible weights was used. In the paper two inputs come from a Hessian at a regularized minimum. I did not check every complex boundary argument, the infinite-dimensional minimizers or their limiting generator traces.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. For a transfer eigenbasis try left and right thermal variances and two scalar estimates on the same centered map. Test the two-level span including the identity correction first. Failure of any endpoint at uniform cost ends this interpolation. It can compare metrics but supplies no group distinction.
- Bosonic minimum output entropy for more general Gaussian channels (2026-12-22) — ARGUED. Check if the channel Hessian supplies both scalar weights with slack at a putative violating minimum.
