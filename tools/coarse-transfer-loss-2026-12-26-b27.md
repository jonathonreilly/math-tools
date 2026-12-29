---
name: Transfer purity from observable dependence and conditional variance
does: Bound fourth-trace loss by an observed affinity deficit and the variance explained in a binary test of conditional resampling.
use_when: Microscopic boundary modes may survive behind a nearly independent table of observables.
kind: decay-and-gaps
field: Transfer operators and conditional probability
status: conditional
checked: Codex derived the sharp bound and extremizing family by hand. Lean 4.37.1 checked scalar steps in work/Amplitude.lean and work/Redraw.lean.
source: https://doi.org/10.5281/zenodo.25646488 §§21–24, pp. 25–28 for projections and https://doi.org/10.5281/zenodo.25646436 §§4, 7, pp. 5, 8–9 for query martingales. Local revision of coarse-transfer-loss, originally motivated by https://mathpreprints.org/BKLBZ.GBSDP/ §4.3 and https://mathpreprints.org/JWDXX.CGRMH/ §4.
found: 2026-12-26
---

## Statement

CHECKED by hand. This revision applies the separator idea to the square root of a density. The transfer result is my derivation. Neither Ising paper claims it. It improves the library coefficient 7 and preserves the old test. The conditional status refers to its use on the Wilson model.

Let \(K\) be a nonzero, nonnegative, real Hilbert–Schmidt kernel between standard probability spaces. Form the probability law with density \(K^2/\|K\|_{HS}^2\) (pointwise square). Denote its marginals by \(\mu,\nu\), and its density relative to their product by \(p\). Ignore null marginal sets. Set \(k=\sqrt p\). In everything below \(E\) refers to **independent** endpoints with these marginal laws. Observe one feature on each end, with independent local randomness allowed by enlarging the spaces. For their joint sigma field \(\mathcal C\) define
\[
 a=E[k\mid\mathcal C],\quad b=\sqrt{E[k^2\mid\mathcal C]},\quad
 h_c=1-Eb,\quad t=E(b^2-a^2),\quad h=1-Ek .
\]
Here \(h_c\) is one minus the affinity of the observed joint distribution with the product of its marginals. The second cost \(t\) is mean within-cell variance of the amplitude. Put
\[
 R=\operatorname{Tr}((K^*K)^2)/\|K\|_{HS}^4,\qquad
 U=h_c+t+\sqrt{2h_ct}.
\]
Then
\[
 \max\{h_c,t/2\}\le h\le 1-R\le 1-(1-U)_+^4
 \le 4U\le (4+2\sqrt2)(h_c+t).
\]
The last coefficient is optimal for general nonnegative kernels even on finite spaces. In particular \(h_c+t\le 1/10250\) implies \(-\log R\le1/1500\). When the costs are very unequal the test \(4U\le1/1501\) is stronger.

**CHECKED stronger test.** Use finite labels and draw a label pair from its true law in both experiments. Choose a hidden fair sign. For \(+\), draw the actual endpoints conditional on the pair. For \(-\), draw the endpoints independently, each from its own marginal conditional on its own label. Let \(V\) be the expected square of the posterior mean of the sign after seeing both endpoints and labels. Put \(H=E[b(b-a)]\). Then
\[
 H\le V\le t\le 2H,\qquad
 1-R\le D_c+4(H+\sqrt{2h_c H}),\qquad
 D_c=1-\operatorname{Tr}[(BB^*)^2],\quad B_{ij}=\sqrt{\Pr_{\rm true}(i,j)} .
\]
Here \(D_c\le\min(1-R,4h_c)\). In every upper bound above one may replace \(t\) by \(V\) or even \(H\). In particular **\(h_c+V\le1/10250\) suffices**. The same coefficient is sharp for these costs. In the example below \(H=\epsilon r^2(1-1/\sqrt n)\), so \(H,V,t\) have the same leading term.

## Why it works

CHECKED. The change to marginal measures implements unitary reweighting on the supports, so \(k\) has the same singular values as the normalized original kernel. Adding independent random marks only appends isometries. Each row and column has \(L^2\) norm one. Testing on constants gives \(R\ge(Ek)^4\). In the four-cycle expansion the other three edges at any fixed first edge contract to a pairing of a unit row and a unit column through a contraction. Positivity gives \(R\le Ek\). Conditional Jensen gives \(h_c\le h\), and \(t=1-Ea^2\le1-(Ek)^2\le2h\).

The key is to keep both projection losses. Put \(d=b-a\ge0\). Then \(d^2\le b^2-a^2\) and
\[
 d=(b^2-a^2)-ad+(1-b)d.
\]
Average and use \(E(1-b)^2=2h_c\) to get \(h=h_c+Ed\le U\). For a direct certificate with \(s=\sqrt2\), the cellwise slack is
\[
 (2+s)[(1-b)^2+2(b^2-a^2)]-2[(1-b)^2+2d]
 =s(1-b-sd)^2+4(1+s)ad .
\]
[Amplitude.lean](../work/Amplitude.lean) checks this identity, its sign, the linear fourth-power bound, the limiting coefficient identity and the scalar budget. Use \(1501(4+2\sqrt2)\le10250\) and \(-\log R\le(1-R)/R\). Operator arguments, expectations, logarithms and limiting constructions are by hand.

CHECKED sharpness. On each side take a uniform pair \((i,j)\in\{1,\ldots,n\}^2\) and observe \(i\). Write \(r=\sqrt2-1\), \(\epsilon=1/n\). For unequal observed indices take \(k=c=\sqrt{(1-\epsilon r^2)/(1-\epsilon)}\). For equal observed indices take \(k=r\sqrt n\) if the hidden indices coincide and zero otherwise. Every row and column has squared norm one, so these really are the marginals. The coarse amplitude is \(c\) off the diagonal and \(r\) on it. Consequently
\[
 t=\epsilon r^2(1-\epsilon),\quad
 h_c=\epsilon(1-r)^2/2+O(\epsilon^2),\quad
 h=\epsilon(1+r^2)/2+o(\epsilon).
\]
The constant functions form a singular pair with value \(1-h\). The other squared singular values sum to \(1-(1-h)^2\), hence contribute only \(O(\epsilon^2)\) to \(R\). Thus \((1-R)/(h_c+t)\to4(1+r^2)/((1-r)^2+2r^2)=4+2\sqrt2\).

**CHECKED conditional resampling proof.** On each occupied cell the two conditional laws have affinity \(A=a/b\). For a posterior mean \(z\) under their equal mixture, \(A=E_{\rm mix}\sqrt{1-z^2}\). Thus \(1-A\le E_{\rm mix}z^2\le1-A^2\) by the chord and Cauchy. Weight by the true cell mass, which is \(b^2\) times the product cell mass. This gives the comparison of \(H,V,t\). Since \(d^2\le bd\), \(Ed=Ebd+E(1-b)d\le H+\sqrt{2h_cH}\). The slack identity above with \(b^2-a^2\) replaced by \(bd\) has the same square and remainder \(2sad\).

Write \(R(g)=\operatorname{Tr}((gg^*)^2)\) for any kernel. On a four-label cell, Cauchy applied to the two opposite-edge products gives \(R(k)\le R(b)=1-D_c\). Conversely \(a\) is a left and right orthogonal compression of \(k\), so \(R(a)\le R(k)\). The bound \(D_c\le4h_c\) follows by testing \(b\) on constants. In \(R(b)-R(a)\) replace the edges one at a time. Bound the other three by the corresponding \(b\)'s. As in the first paragraph, their integral at any fixed edge is at most one. Hence \(R(b)-R(a)\le4Ed\), giving the stated refinement. This uses the observed table as in the library's cycle-recovery entry. The error here uses one conditional redraw on a single pair of endpoints.

**CHECKED how to measure the remainder.** Reveal increasingly fine binary data from the two boundaries, starting with the labels. Under the mixture the posterior mean is a martingale starting at zero. Given the history, let its value be \(z\), and \(p_+,p_-\) the next success probabilities in the two experiments. With \(r=((1+z)p_++(1-z)p_-)/2\) the next conditional variance increment is
\[
 \frac{(1-z^2)^2(p_+-p_-)^2}{4r(1-r)}
\]
for \(0<r<1\), zero on deterministic steps. Indeed the conditional covariance of the sign and the answer is \((1-z^2)(p_+-p_-)/2\). Divide its square by the answer variance since every function of a binary answer is affine. Orthogonality sums these expected costs to \(V\) for a generating sequence by bounded martingale convergence. For an incomplete record the missing conditional variance of the **full posterior mean** must be added. [Redraw.lean](../work/Redraw.lean) checks the cleared innovation and variance identities, cell order and sharpened slack. The probability and operator arguments are by hand.

## Limits

Sharpness here does not assert sharpness for positive semidefinite Wilson transfers. Signed amplitudes may hide phase information. A table alone misses a perfectly copied hidden index. A fixed number of singular values cannot upper-bound the entire loss.

CHECKED ways to estimate \(t\). Let \(P,Q\) average over the unobserved parts of the first and second endpoints separately under the product measure. They commute, \(a=PQk\), and
\[
 t=\|(I-P)k\|_2^2+\|(I-Q)Pk\|_2^2 .
\]
The same summation works for a nested sequence of refinements. If on each fiber the corresponding marginal satisfies a gradient Poincaré bound with feature-dependent constant \(C_x,C_y\), apply it on the two ends, using \(\|(I-Q)Pk\|\le\|(I-Q)k\|\). For smooth positive \(p\) with rows and columns in the form domains this gives
\[
 t\le\tfrac14 E_{\rm joint}\left[C_x|\nabla_x\log p|^2+C_y|\nabla_y\log p|^2\right].
\]
The score must include the marginal subtraction. No bound uniform over all frozen exteriors is assumed by the identity.

## Tried on

- Yang–Mills (2026-12-26) CHECKED conditional reduction, open. For each axis use the nonnegative symmetric half-period kernel \(K=T^{D/2}\) at even \(D\), with the other sides unchanged. Then \(R=Z_{\rm long}/Z_{\rm short}^2\). The four log losses have weights \(8,4,2,1\), so the stated log budget suffices. Start with gauge-invariant coarse observables at fixed physical smoothing radius. Refine at dyadic radii and price the squared differences in \(k\), keeping the product of the actual marginals. A coarse cost above the allocated threshold rejects this sufficient test. A coarse cost above the assigned log loss rejects even the axis budget. An unsummable upper estimate does not disprove the seed.
- Free transverse mode (2026-12-26) CHECKED failure. A single oscillator with \(\omega D_{\rm phys}=2\pi\) has \(1-R=2/(e^{2\pi}+1)>2/1201\). Thus **every** coarsening fails the sufficient test. The massive free control and scope are in [coverage](../coverage.md). Neither control proves that weakly coupled SU(2) behaves differently from compact U(1).
- Uniform mixing of discretized fields (2026-12-26) ARGUED, untested. Retain a fixed low-frequency band. A single further binary test with explained variance above the remaining budget rules out the proposed resolution. Diverging conditional gradient bounds alone rule out only that estimate.
