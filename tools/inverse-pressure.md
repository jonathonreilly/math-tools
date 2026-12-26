---
name: Inverse construction of a two-sided pressure law
does: Build a confining nonlinearity whose excessive height derivative forces a favorable mixed term.
use_when: A tangent barrier blows up correctly but the derivative in a signed parameter has the wrong sign near its poles.
kind: construction
field: Geometric PDE
status: proved
checked: CHECKED by Codex by differentiating the inverse and testing both regions, including negative drift.
source: [Positive drift version](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/sections/pressure.tex) · [Signed pressure proposition and inverse construction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/pressure.tex)
found: 2026-12-22
---

## Statement

PROVED · For any $A,P,\epsilon,b>0$ choose $0<S\le1,T\ge10$ and smooth $F:(-S,S)\times\mathbb R\to\mathbb R$ odd in $x$, with poles $\pm\infty$ at $\pm S$ locally uniformly in $t$. With $N=\sqrt{t^2+T^2}$ it satisfies
$$
F_x\ge AN,\quad |F_t|\le\epsilon |F|,\quad FF_t\le\epsilon F_x,\quad F_x\le bN^2+\epsilon F^2,
$$
and at each point $F_x\le bN^2$ or $-FF_t\ge PF_x$.

## Why it works

Use $k\ge\max(A,1/\epsilon,\pi/2)$, $S=\pi/(2k)$ and $Y\ge1$ with $6kY^{-3}\le b/2$. For pressure $f>0$ set $q=f^{2/3}$, $(y,z)=(t,T)/q$, $R=\sqrt{y^2+z^2}$. Choose $m=D\exp(-\arctan(y)/8)$ above both $Y$ and $16kP(1+Y^2)$ on $|y|\le Y$. Average $\max(R,\lambda m)$ over a smooth probability density compactly supported in $(1,2)$ to get $G$. The average is smooth even at the origin. Then $G_y\le1$, $G_y\le-2kP$ on $R\le Y$ and $G/2\le B=G+2(yG_y+zG_z)\le3G$ by checking the two branches.

Invert $x=X(f,t)=k^{-1}\arctan(\sqrt q/G)$. Directly,
$$
X_f=B/[3kq^2(1+G^2/q)],\quad FF_t/F_x=-fX_t=G_y/[k(1+G^2/q)],\quad F_t/F=3G_y/(qB).
$$
Thus $NX_f\le1/k$. Near zero $G=R$ gives $F=N\tan(kx)$, so extend oddly. Take $T$ large enough for $3\sup(R|G_y|/B)/T\le\epsilon$. Outside the disk $F_x/N^2\le6k(Y^{-3}+\sup_{R>Y}(G/R)^2/T)$. Inside, $q\ge T/Y$ so require $G^2/q\le1$ and $T\min_{R\le Y}B/(6kY)\ge1/\epsilon$. These give the large mixed term and $f^2X_f\ge1/\epsilon$ there. All suprema are finite before $T$ is fixed.

## Limits

The scale $T$ can be large. The simple tangent has $FF_t>0$ at positive drift and unbounded $F_x/N^2$ near a pole. The construction corrects that precise defect. Application still needs a graph comparison.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No use seen without a differential inequality in a continuous barrier variable and a drift with a favorable mixed term. The letters denoting pressure here have no thermodynamic interpretation.
