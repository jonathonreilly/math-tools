---
name: Testing a conditional tilt against a hidden mixture
does: Reject a trial space when one observed conditional law is too broad or many are sharper than any hidden conditional component.
use_when: A transfer density has a known diagonal law, and a proposed embedding gives every trial vector the same conditional profile.
kind: counterexample
field: Probability and lattice gauge theory, local extension
status: conditional
checked: I derived the cap, mixture and projection arguments by hand. Lean checked the scalar combinations in work/Band.lean.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental Lemma 1 for the reference support motivation. The estimates here are local, using the revision of LIBRARY/tools/link-band.md.
found: 2026-12-26
---

## Statement

**CHECKED · local extension.** On \(L^2(\Omega,\mu)\) let \(A\) be positive of trace one with position law \(\nu(E)=\mathrm{Tr}(A1_E)\). Let \(P\) be an orthogonal projection. If \(\nu(F^c)\le u+v\) and every unit range vector \(f\) has \(\int_F |f|^2d\mu\le v\), then
\[
 p=\mathrm{Tr}(PA)\le(\sqrt v+\sqrt{u+v})^2\le2u+4v.
\]
For instance, suppose that except in environments of \(\nu\)-probability at most \(u\), there are at least \(n/2\) observed binary tests, their set fixed by the environment. Conditional on the environment and any extra hidden data, the target tests are independent with success probabilities at most \(q\). Under every trial law \(|f|^2d\mu\), conditional on the observed environment, they are independent with probabilities at least \(q+2\epsilon\), \(\epsilon>0\), whenever that environment is good. Then \(v=1/(2n\epsilon^2)\) works. No independence after averaging the environment is required.

**CHECKED · SU(2) application.** Take the Wilson slice law and \(b_*=(51+12\log(\beta)/V)/\beta\) from [link-band](link-band.md), with \(\beta\ge1\). In particular the lattice is four-dimensional and periodic, side lengths at least three, Haar probability on each positive link, one action \(1-\mathrm{Re\,tr}(U_p)/2\) per geometric plaquette. Let \(P\) project onto any closed subspace of functions
\[
 f(u)=e^{-\gamma S_{\rm sp}(u)/2}h(u_{\rm rest}),\qquad \gamma\ge0,
\]
where \(S_{\rm sp}\) is the sum of these actions in a spatial slice and \(h\) ignores a specified link on that slice. There are no restrictions on \(h\) beyond square integrability. Then
\[
 p\le(2+8\gamma)b_*,\qquad
 p\le 2b_*+\frac{3(1+6\beta)}{2\gamma}\quad(\gamma>0).
\]
In particular if \(\beta\to\infty,\ \log\beta=O(V)\), either \(\gamma/\beta\to0\) or \(\gamma/\beta\to\infty\) forces \(p\to0\).

**CHECKED · stronger upper exclusion.** Suppose \(h\) ignores \(n\) slice links with no two on one plaquette. As \(\beta,n\to\infty\), already \(\liminf\gamma/\beta>3/2\) forces \(p\to0\). No rate of growth of \(V\) is needed in this last implication.

## Why it works

**CHECKED · separating event.** Factor \(A=HH^*\). Split \(PH\) at \(F\) and use \(\|P1_F\|=\|1_FP\|\le\sqrt v\) on one part, \(\|1_{F^c}H\|_{\rm HS}\le\sqrt{u+v}\) on the other. For the binary test take \(F\) to mean a good environment and a success fraction at most \(q+\epsilon\). Under either conditional product the variance of that fraction is at most \(1/(2n)\). Apply Chebyshev on each side before mixing.

**CHECKED · radial identities.** A unit quaternion \(x\) with density proportional to \(e^{a h\cdot x}\), \(a\ge0,\ |h|=1\), has \(y=1-h\cdot x\) of density proportional to \(e^{-ay}w(y)\), \(w(y)=\sqrt{y(2-y)}\), \(0<y<2\). Integrate \(((2-y)w)'\) and \((yw)'\) against the exponential. The endpoint terms vanish, giving
\[
 \mathbb E(1/y)=2+a\mathbb E(2-y)\le2+2a,\qquad
 a\mathbb E y\le3/2.
\]
Indeed the two derivatives divided by \(w\) are \(1/y-2\) and \(3/2-y/(2(2-y))\). For any other fixed axis the reciprocal moment can only decrease. Write the product of the density and the reciprocal as integrals of intersections of caps. Aligned caps attain the smaller cap's measure at each pair of levels.

**CHECKED · one link.** Enlarge the trial space by allowing every function of the remaining links. This larger projection acts fiberwise. At fixed other slice links each normalized trial profile squared is a spherical tilt with parameter \(\gamma|J|\), where \(J\) is the sum of the four spatial unit staples. Each incident normalized trace is a real linear functional of the quaternion with a unit coefficient. In the full Wilson law conditioning on all other links gives a tilt of parameter at most \(6\beta\) from six staples.

For a spatial face through that link use its defect \(s\). The first radial identity gives \(\|s^{-1/2}PH\|_{\rm HS}^2\le(2+8\gamma)p\) for the enlarged space. Pair with \(\sqrt s H\) as in link-band. This proves the first bound.

On the environment \(G=\{|J|\ge2\}\) put \(y=1-x\cdot J/|J|\). Off \(G\) the four spatial defects sum to at least two, so \(\nu(G^c)\le2b_*\). The enlarged projection commutes with \(1_G\). Write \(p_G=\|1_GPH\|_{\rm HS}^2\). Now use the weights in reverse order,
\[
 p_G^2\le \|1_G\sqrt y\,PH\|_{\rm HS}^2\|1_Gy^{-1/2}H\|_{\rm HS}^2
 \le \frac{3p_G}{4\gamma}(2+12\beta).
\]
The target estimate comes from conditioning in the full box, then averaging. The center \(J/|J|\) is fixed under that conditioning. Add \(\nu(G^c)\) to conclude.

**CHECKED · many links.** Choose \(0<\rho<4\) and \(c>6\) with \(\gamma(4-\rho)\ge c\beta\) eventually. Use the other slice links as the observed environment. Call a link good if \(|J|\ge4-\rho\). The expected number of bad links is at most \(4nb_*/\rho\) by the four incident defects. The probability of fewer than \(n/2\) good links is at most \(u=8b_*/\rho\).

On the good links test \(1-x\cdot J/|J|\le1/\beta\). All axes and the good set are fixed by the observed environment. The trials factor conditionally. The target factors given all remaining spacetime links since no two tested links share a face. For tilt \(a\) the cap probability is maximal at alignment by the cap intersection argument and increases with \(a\) at alignment by the likelihood ratio. Thus every target conditional probability is bounded above by the aligned value at \(6\beta\), and every trial probability is bounded below by the aligned value at \(c\beta\).

For \(a=k\beta\), change variables \(z=\beta y\). The aligned cap probability tends to
\[
 \frac{\int_0^1 e^{-kz}\sqrt z\,dz}{\int_0^\infty e^{-kz}\sqrt z\,dz}
 =\frac{\int_0^k e^{-t}\sqrt t\,dt}{\int_0^\infty e^{-t}\sqrt t\,dt}.
\]
The extra factor \(\sqrt{2-z/\beta}\,1_{z\le2\beta}\) is bounded and tends to \(\sqrt2\). The two limits are strictly separated. Take \(q\) equal to the finite upper value at \(6\beta\) and a fixed sufficiently small \(\epsilon>0\). The binary test gives \(p\le16b_*/\rho+2/(n\epsilon^2)\).

## Limits

**CHECKED.** A marginal is generally a mixture after integrating the temporal links. Substituting a product distribution at that stage would invalidate the argument. Tests must be observable on the slice. The estimate gives only necessary conditions on a specific trial family. The value \(3/2\) comes from comparing six staples with four. Equality and optimality are unresolved.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), worked as a falsifier.** For the [conditionally normalized lift](../coverage/2026-12-23.md) the denominator and coarse function ignore every unused link. If their number diverges one can greedily take a growing set with no shared plaquette, since each link has only boundedly many conflicts. Fixed \(\gamma\) and \(\gamma=2\beta\) both fail in the indicated regimes. The cap argument leaves \(\gamma=\beta\) open. The [neighboring-force test](collinear-force.md) excludes that case as well when enough omissions occur along a line. An analogous concentration mismatch can occur in U(1).
