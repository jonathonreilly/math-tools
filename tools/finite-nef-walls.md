---
name: Finite walls and an amplified test for a nef face
does: Turn one-sided bounds on ray lengths into a finite rational description and force nearby zero faces into the limiting face.
use_when: An adjoint has real coefficients, but the vertex degrees are discrete and an extrapolated adjoint still has bounded negative length.
kind: comparison
field: Compact Kähler birational geometry
status: proved
checked: CHECKED by Codex for the common generator, finite range, strict endpoint and equality example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-ordinary-minimal-model-programs-on-compact-Kahler-fourfolds-September-24-2026/build/sections/06-perturbation.tex#L117-L349 (§6, rational boundaries and perturbation) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-ordinary-minimal-model-programs-on-compact-Kahler-fourfolds-October-6-2026/build/sections/06-perturbation.tex#L685-L827 (§6, relative degree transport)
found: 2026-12-26
---

## Statement

**PROVED (numerical form of the two steps).** Take a closed pointed cone with a compact convex base in a finite-dimensional real vector space. Test linear forms \(D_0,\ldots,D_s\) on extreme rays. Each ray negative for any form has a nonempty common set of allowed generators. On all of them \(D_j\) has values in \(\ell_j^{-1}\mathbb Z\) for fixed positive integers \(\ell_j\). For each negative \(D_j\) there is such a generator with value at least \(-L\), \(L>0\), possibly different for each \(j\).

On \(\sum t_j=1,\ t_j\ge\delta>0\) with rational \(\delta\), the condition \(\sum t_jD_j\ge0\) on the cone is a rational polytope, possibly empty. A single test per relevant ray suffices, with coordinates in
\[
 [-L,L(1-\delta)/\delta)\cap\ell_j^{-1}\mathbb Z.
\]
In particular any feasible form there is a convex combination \(P=\sum u_j P_j\) of nonnegative rational combinations (rational barycentric coordinates), with positive weights after omissions. Choose new denominators \(h_j\) for these \(P_j\).

For the second step suppose every negative extreme ray of \(A=mQ-(m-1)P\) admits a generator with \(A\ge-L\) and \(h_jP_j\) integral there. If \(c=\min u_j/h_j\) and \((m-1)c>L,\ m>1\), every extreme ray with \(Q\le0\) has \(P_j=0\) for every \(j\). If \(Q\ge0\) on the cone then \(\ker Q\) on that cone lies in \(\ker P\).

## Why it works

**CHECKED.** On a ray minimize the absolute degree of just one negative vertex over allowed generators. Discreteness attains it and positive proportionality makes that generator shortest for all negative vertices. Thus all coordinates are at least \(-L\). A violating mixture implies \(t_jD_j<L(1-t_j)\). Only finitely many degree vectors survive, even for infinitely many rays. If \(Q\le0<P\) on a ray then \(A<0\), yet on the length witness \(mQ=A+(m-1)P\ge-L+(m-1)c>0\). Use the compact base of the zero face for the last assertion.

**PROVED.** In September §6, vary the positive support of a klt boundary inside a rational klt simplex on a globally Weil \(\mathbb Q\)-factorial compact Kähler fourfold with rational canonical line bundle. Use \(D_j=K+C^j\), \(L=8\) and \(m\) fixed *before* shrinking the perturbation. Integral line bundles descend and pull back through trivial flips. **CITED.** The ray length theorem and cone duality provide the tests. October §6 projects rational cohomology off the smooth base by \(1-f^*f_*(-\smile H^e)/f_*H^e\) for a relatively ample class \(H\), relative dimension \(e\), and all holomorphic two-forms pulled back. The resulting rational classes have type \((1,1)\), with the same vertical degrees.

## Limits

**CHECKED.** At equality take the positive half-line, unit generator, \(P=1,Q=0,L=m-1\). The endpoint fails. The bounds need no uniform grid for positive mixtures of arbitrary real coefficients. They do need the denominators of the chosen pieces on later witnesses. The library's integral-ray-grid handles transport separately. I did not check the existence of either global program or the cited analytic cone theorem.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Small continuous rotations vary plaquette losses through arbitrarily small positive values. A proposed discrete substitute must first quantize the tested degrees uniformly along the cutoff sequence.
- **ARGUED · Higher-dimensional termination of flips (2026-12-26).** Test extrapolation on a common log resolution. A coefficient reaching one before the required \(m\) invalidates this use of a klt length bound. Open.
