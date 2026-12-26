---
name: Balanced sphere tests against a geometric square
does: Turn metric and Hessian comparisons into a sharp critical Sobolev constant.
use_when: A candidate below the concentration threshold has a stable second variation in weighted mean-zero directions.
kind: comparison
field: Geometric analysis
status: proved
checked: CHECKED by Codex by tracing the Hessian and summing the normalized variations. Regularity and compactness inputs were not reproved.
source: [Comparison maps and balancing](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/build/sections/02-maps.tex) · [Geometric square and balanced variations](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/build/sections/03-sobolev.tex) · [Singular cutoffs and profile integration](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/build/sections/05-comparison.tex)
found: 2026-12-22
---

## Statement

PROVED · In a smooth complete simply connected $(m+1)$-manifold with sectional curvature at most $-b^2$, $b=0$ or $1$, let $\Sigma^m$ be a locally $C^{1,1}$ immersed hypersurface, $m\ge3$. Write $mh=\operatorname{div}_\Sigma N$ for either local unit normal. For Lipschitz $v$ compactly supported in the interior, or $v\in H^1_0(U)$ with $U$ relatively compact there, put $q=2m/(m-2)$, $c=q-2$, $\alpha=(m-2)/2$, $s_m=|S^m|$. Then
$$
Q(v)=\int_\Sigma c|\nabla v|^2+m(h^2-b^2)v^2\ \ge m s_m^{2/m}\|v\|_q^2.
$$

## Why it works

Use an ambient pole $p$, $r=d(p,x)$, $\theta=\log_p(x)/r$, $S(r)=r$ or $\sinh r$ respectively, $C=S'$. Set $z=a S(r/2)/C(r/2)$, $\Phi=(2z\theta,1-z^2)/(1+z^2)$ and $e^u=f=a/(C(r/2)^2+a^2 S(r/2)^2)$ with $a>0$. The map extends over the pole. Radial comparison gives $\|d\Phi\|_{\rm op}\le f$ and
$$
\nabla_M^2 u\le du\otimes du-\tfrac12(b^2+f^2+|\nabla_M u|^2)g .
$$
CHECKED · The angular sign comes from $u'\le0$. Trace tangentially, using $\Delta_\Sigma u=\operatorname{tr}_\Sigma\nabla_M^2u-mhNu$. Integrate against $2v^2$ and use $c\alpha=2$ to get
$$
Q(v)\ge\int mf^2v^2+m(h+Nu)^2v^2+c|\nabla v-\alpha v\nabla u|^2.
$$

PROVED · On a connected domain with a nonempty open exterior in its component, a subthreshold infimum has a normalized minimizer $\psi$ by local Euclidean Sobolev, Rellich and mass splitting (CITED inputs). Choose $(p,a)$ with $\int|\psi|^q\Phi=0$. Parallel transport the first coordinates to a fixed center. On the side of a sufficiently large ball of poles the average points inward by distance convexity. At small and large scale the last component has opposite signs, uniformly by compact support and absence of atoms. Apply the inward vector field version of Brouwer.

For each coordinate $w$ of $\Phi$, stability gives $Q(\psi w)\ge(q-1)Q(\psi)\int|\psi|^qw^2$. Testing the first variation with $\psi w^2$ gives $Q(\psi w)=Q(\psi)\int|\psi|^q w^2+c\int\psi^2|\nabla w|^2$. Sum and cancel $q-2=c$. Thus $Q(\psi)\le\int\psi^2|d\Phi|_{\rm HS}^2\le m\int\psi^2 f^2$. The square forces $\psi e^{-\alpha u}$ constant on the whole component after zero extension, impossible. To treat an entire compact component, first excise a point with gradient energy $O(\delta^{m-2})$.

## Limits

For the confined perimeter profile $I(V)$, a constant test requires zero capacity of the singular set, full area including contact, and $0\le h\le I'(V)/m$ there and on the free surface with outward orientation. With these inputs one gets $I'\ge m\sqrt{b^2+(s_m/I)^{2/m}}$ at differentiability points. Integrating the model volume as a function of area uses profile regularity. The square alone supplies none of those inputs.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. On a configuration quotient first test the signed Hessian comparison at a regular point and the pole construction at reducible orbits. Compact group curvature and a cut locus already obstruct taking this model globally.
- ARGUED · Sharp Sobolev inequalities for higher codimension in curved ambient spaces are a natural target. Check the normal vector square before tackling compactness.
