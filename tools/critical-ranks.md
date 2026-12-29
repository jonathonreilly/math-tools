---
name: Signed Jacobian transport by critical-value ranks
does: Compare a signed mean by matching saddles injectively to higher maxima under an equivariant law.
use_when: A signed Jacobian can be expressed in terms of moments and its fibers are critical points of a potential.
kind: rigidity
field: Geometric function theory
status: proved
checked: CHECKED by Codex, index signs, change of density, box exhaustion and the strict equality obstruction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Brennans-conjecture-and-sharp-inverse-square-integral-means-September-24-2026/paper.pdf §§5–7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-inverse-first-power-bound-for-univalent-functions-September-24-2026/paper.pdf §§5–7
found: 2026-12-26
---

## Statement

**PROVED** Use the two hypothesized \(p,b\) laws in [inverse-area-escape](inverse-area-escape.md), with its \(k,V\). For \(G=F-iyF'/k,\ J=\det DG/|F'|^2\), one has \(EJ(i)\le0\). In the \(p=1\) paper equality forces \(J(i)=0\) almost surely. This excludes both proposed growth regimes. The resulting circle averages of \(|f'|^{-p}\) for injective holomorphic disk maps normalized by \(f(0)=0,f'(0)=1\) are \(O_\epsilon((1-r)^{-1-\epsilon})\) for \(p=2\), every \(\epsilon>0\), and \(O((1-r)^{-1/4+\delta})\) for some universal \(\delta>0\) for \(p=1\).

## Why it works

**CHECKED** At \(G(z)=\xi\), \(\nabla\log V_\xi=0\), its Hessian has determinant \(-k^4J/y^4\) and trace \(-k/y^2\). Thus \(J>0\) marks saddles. For regular targets compact positive superlevels have finitely many critical points above any threshold. At a regular level each boundary curve bounds a filled disk by the minimum principle. Gradient winding gives maxima minus saddles plus poles equal to the number of components. There is at most one pole. Order finite maxima and saddles separately by decreasing value and pair equal ranks. Break ties lexicographically in \((x,y)\). Local inverse branches give a countable Borel enumeration, and rebasing preserves the ranks. In the strict version distinct branches have unequal target differentials \(\operatorname{Re}(d\xi/(F(z)-\xi))\), so ties occur only on a null set.

For each sign, pushing \(y^{b-1}|F'|^{-p}J_\pm\,dA\) through \(G\) gives weight \((V_\xi/k)^{p+2}\) per point. Thus the partner pays even after multiplying each saddle by the partner-to-saddle weight ratio \(c\). Truncate pairs by height ratio in \([1/N,N]\) and horizontal displacement at most \(Ny\). On \([-Y^2,Y^2]\times[1,Y]\) the enlarged box costs only \((1+N/Y)(1+2\log N/\log Y)\) under the expected density \(dx\,dy/y\). Send \(Y\) then \(N\) to infinity to obtain \(E[cJ_+(i)]\le EJ_-(i)\). Bad fibers have zero positive root mass by integrating first on a fixed box and applying covariance. When \(c>1\) equality forces both signs to vanish.

## Limits

**CHECKED** For \(q=-iyF''/F'\), differentiating the constant-test identity gives \(E\Re q(i)=-b/p,\ E|q(i)|^2=b(b+1)/p^2\). Substitution in \(k^2J=k(k-1)+(2k-1)\Re q+|q|^2\) gives means for \(k^2J\) of \(k(k-1)\) and \((4b-1)(b+2)/9\) respectively. In the latter equality case covariance and continuity give \(J\equiv0\), hence \(|q+1/4|=1/2\). The harmonic function \(\log|F''/F'|\ge-\log(4y)\) is impossible. On \([-1,1]\times[\eta,1]\) compare from below with \(-\log4+\log(1/\eta)\cos(\pi x/2)\sinh(\pi(1-y)/2)/\sinh(\pi/2)\) and let \(\eta\downarrow0\). The argument gives no numerical \(\delta\). The disk sampling comparison was not independently audited.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. Try the index count before proposing a pairing on a gauge slice. Holes or several poles in one component can leave saddles unpaid. Strict gain alone would also require a compact extremizing law.
