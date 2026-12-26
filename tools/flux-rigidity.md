---
name: Flux and coordinate moments force a sphere
does: Recover radial alignment from a first variation identity and a lower bound on the first eigenvalue.
use_when: An extremizer has constant mean curvature in a weak sense and ambient logarithms are contractions.
kind: rigidity
field: Riemannian geometry
status: proved
checked: CHECKED by Codex by expanding the radial defect, evaluating the surface cutoff and testing the equality constants. Singular regularity was not verified.
source: [Identities across the singular set](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/build/sections/07-equality-regularity.tex) · [Barycenter and dimensions at least four](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/build/sections/08-rigidity.tex#L18-L112) · [Dimension three and ball recovery](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/build/sections/08-rigidity.tex#L150-L311)
found: 2026-12-22
---

## Statement

PROVED · The moment argument needs only a nonzero, compactly supported, finite rectifiable hypersurface measure $\mu$ of dimension $m$ in a smooth Hadamard $(m+1)$-manifold. Write $T$ for its tangent plane, $N$ a measurable unit normal, $A=\mu(M)$, $R>0$. Assume for compactly supported smooth ambient vector fields $X$ and smooth real functions $w$ of zero $\mu$-mean that
$$
\int\operatorname{div}_T X=\frac mR\int\langle X,N\rangle,\qquad
\int|\nabla_T w|^2\ge\frac m{R^2}\int w^2 .
$$
Then some pole $p$ satisfies $\nabla(d_p^2/2)=RN$ almost everywhere and the support lies on its radius $R$ sphere. In the manuscript $m\ge3$ and the spectral inequality comes from stability at the constant in the sharp hypersurface inequality.

## Why it works

Minimize the integral of $D=d_p^2/2$ over poles. The components of $\log_p x$ have zero mean. Their total tangential gradient square is at most $m$ by comparison, so $\int d_p^2\le R^2 A$. But $\nabla^2D\ge g$ and the flux formula with a cutoff equal to one near the support give $\int\langle\nabla D,N\rangle\ge RA$.

CHECKED · Subtract twice this flux in the expansion of $\int|\nabla D-RN|^2$. Even if the spectral lower bound is weakened by a factor $1-\delta$, $0\le\delta<1$, the defect is at most $R^2 A\delta/(1-\delta)$. At zero defect use continuity of the distance.

PROVED · A substitute for the spectral premise when $m=2$ uses a closed embedded $C^{1,1}$ surface of area $4\pi R^2$ with continuous normal and the stated flux law for area. Put a pole $p$ **on** the surface. For $Y=\nabla D/d_p^2$, $t=\langle Y,N\rangle$ one has $\operatorname{div}_T Y\ge2t^2$. In the flux law insert $\chi(d_p/\epsilon)Y$, with $\chi$ increasing smoothly from zero to one between 1 and 2. Then
$$
\int\chi\left[\frac1{2R^2}-2(t-1/(2R))^2\right]\ge
\int\frac{\chi'(d_p/\epsilon)}{\epsilon d_p}|\nabla_T d_p|^2\to2\pi .
$$
The single tangent sheet gives $2\pi\int_1^2\chi'=2\pi$. The constant exhausts this budget. Continuity off the diagonal yields $t=1/(2R)$ for every distinct pair. Now fix $x$, vary $p$, and obtain $|\log_x p+RN(x)|=R$ in **one** Euclidean tangent space.

## Limits

An offset sphere in logarithmic coordinates need not be a metric sphere. For the boundary support of a bounded set, perimeter zero off the sphere makes the indicator constant on each complementary component. Positive volume selects the inside. If its volume is also Euclidean ball volume, the exponential pullback metric dominates the flat one and its determinant forces equality everywhere inside. This gives a flat ball only. The surface cutoff depends on multiplicity one.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. A sharp spectral inequality is already a premise. Reversing the moment test gives an upper spectral bound.
- ARGUED · Quantitative Cartan–Hadamard rigidity is a natural test. The defect controls a weighted mean square. Thin appendages would defeat a direct Hausdorff estimate.
