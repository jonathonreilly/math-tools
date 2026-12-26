---
name: A nilpotent probe for two simultaneous passages
does: An equivariant quadratic response converts a reflected fourth moment into a relative bound on a rare double passage.
use_when: A diagonal response is observable but the event of interest needs two distinct transports.
kind: bound
field: Random-cluster loops and SU(2) representation theory
status: proved
checked: Codex, projection constant, both minimal coefficients and common-frame Haar reduction by hand, flux moment algebra in Lean (Flux.lean)
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/paper.pdf §17 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/build/sections/endpoint-field.tex#L221
found: 2026-12-22
---

## Statement

**PROVED** (comparison isolated from the endpoint proof). Let \(A(V)=T(V\otimes V)\) for a complex-linear intertwiner from the symmetric square of complex traceless \(2\times2\) matrices under SU(2) conjugation to a unitary representation. Put \(E=e_{12}, F=E^*, H=\operatorname{diag}(1,-1)\). For any invariant vector \(b\),
\[
 \|A(E)\|^2\le (3/8)\|A(H)-b\|^2 .
\]
The numerical constant is **CHECKED** here. Suppose the left side equals \(\mathbb E K\), where \(K\) is the \(t^2u^2\) coefficient in the product over loops of half-traces of alternating factors \(I+ta_iE,I+ub_iF\) with real fluxes of modulus at most one. Let \(M\) count all such pairs, \(B\) be the bad event at \(M=2\), and \(p\) a probability. Require \(K\ge0\) on good \(M=2\), \(K\ge1/4\) on a good subevent of probability \(\ge c p^2\), and
\[
 \mathbb E[M^4 1_{B\cup\{M\ge3\}}]\le c p^2/8 .
\]
Then \(p^2\le3\|A(H)-b\|^2/c\). In particular a reflected centered square with norm squared \(O(s^4)\) gives \(p=O(s^2)\).

## Why it works

**CHECKED.** Use Hilbert–Schmidt norm and the orthonormal Pauli basis divided by \(\sqrt2\). The symmetric square splits as scalar plus irreducible traceless symmetric tensors. \(E\otimes E\) has zero contraction and norm one. \(H\otimes H\) has squared norm four, of which \(4/3\) is scalar. The intertwiner scales squared norms on spin two by one common number. Subtracting an invariant vector cannot cancel that component.

Nilpotence merges successive visits of one kind. \(K=0\) for \(M<2\) and \(|K|\le {M\choose2}^2\le M^4\) by counting choices. At two periods the multiplier of the four fluxes is \(1/2\) on one loop, \(1/4\) on two. The good part minus the indicated errors leaves \(cp^2/8\). In the paper integer fluxes on one simple loop with net winding difference at most one must cancel in pairs when all nonzero. For two loops, nesting or disjointness makes the two endpoint choices agree or both switch.

## Limits

**PROVED** for planar critical FK at \(q=4\), with **CITED** bulk arm separation and field inputs. The manuscript obtains \(\limsup_{\delta\to0}\pi_4^\delta(r,R)\le C(r/R)^2\) for fixed \(0<r<R\). It first fixes small endpoint disks, then takes the separation ratio small. I did not verify the conditional searches, Gaussian limit or construction of the positive event. An absolute small error can exceed \(p^2\).

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), failed for the direct joined trace.** Averaging a lone \(E\) gives zero by diagonal rotations. Instead put two holonomies \(g,h\) in one frame. Write \(G=UgU^{-1}, J=UhU^{-1}\) with the same Haar \(U\). Test
  \[
  C(g,h)=\tfrac12\mathbb E_U\Re\operatorname{tr}(EGFG^{-1}EJFJ^{-1})
  =\tfrac12\mathbb E_U\Re(G_{22}^2 J_{22}^2).
  \]
  The last equality uses \((GFG^{-1})_{21}=G_{22}^2\) and \(EXE=X_{21}E\). Take the usual Pauli matrices \(\sigma_i\) and \(g=i\sigma_3\). The two diagonal components of \(U\sigma_3U^{-1}\) and \(U\sigma_1U^{-1}\) at entry 22 are \(n_3,n_1\) for a uniform unit vector \(n\). By rotation invariance \(\mathbb E n_3^2=1/3,\ \mathbb E n_3^4=1/5,\ \mathbb E n_3^2 n_1^2=1/15\). For the fourth moments expand \(((n_3+n_1)/\sqrt2)^4\) and use \(|n|=1\). For \(h=(I+i\sigma_1)/\sqrt2\) this gives \(C=-\mathbb E[n_3^2(1-n_1^2)]/4=-1/15\). For \(h=i\sigma_1\) it gives \(C=1/30\). Both pairs fail to commute. Even common-frame averaging leaves a sign problem.
- **ARGUED · Reflected Yang–Mills test (2026-12-22), open.** With \(h=g^{-1}\) and \(z=(\operatorname{tr}g/2)^2\), **CHECKED** \(C=(3+4z+8z^2)/30\ge1/10\) by the same moments. Pairing removes the sign but keeps an order-one background. Try centering the boundary states before taking a reflected norm. Discard it if that norm remains large on a single passage or the discarded channels cost more than the two-passage signal. Neither this calculation nor the planar comparison controls the full trace.
- **ARGUED · Four-state Potts logarithmic corrections (2026-12-22), open.** Seek a finite-mesh fourth cumulant estimate strong enough to resolve a logarithm in the arm probability. The iterated limit loses it.
