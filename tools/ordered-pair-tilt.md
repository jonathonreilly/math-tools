---
name: Monotonicity of a centred integral on two ordered regions
does: Rewrites a moving mean subtraction as a positive pair integral and bounds its logarithmic derivative.
use_when: An inverse parameter is defined by a normalized difference of singular integrals whose separate derivatives have no useful sign.
kind: comparison
field: Billiards and potential theory
status: proved
checked: CHECKED by the reader for pair cancellation, absolute convergence and the strict sign.
source: https://hexagonmath.org/2612.06374v1 §3.1 (13) p. 5 and §5 (25)–(28) pp. 7–8
found: 2026-12-26
---

## Statement

PROVED in the paper for $0<C<h<B<A$, $I=(-\infty,0)$, $J=(0,C)$, $f(t)=1/(B-t)$,
\[
 d\mu_h(t)=\frac{dt}{\sqrt{(A-t)(C-t)(h-t)}},\quad
 M_h=\mu_h(I\cup J),\quad K_h=M_h^{-1}\int_{I\cup J} f\,d\mu_h .
\]
The transverse rate
\[
 \lambda(h)=\sqrt{(A-B)(B-C)(B-h)}
 \int_J(f-K_h)\,d\mu_h
\]
is positive with $(\log\lambda)'<-1/(2(B-h))$.

CHECKED generalization. The same inequality holds for any two measurable regions $I<J$ below $C$, strictly increasing bounded $f$ there, and $d\mu_h=(h-t)^{-1/2}d\nu(t)$ for fixed positive $\nu$ giving both regions finite positive tilted mass. The factor $\sqrt{(A-B)(B-C)}$ may be any positive constant.

## Why it works

CHECKED. On expanding the mean, the $J\times J$ contribution cancels. The integral equals $M_h^{-1}\int_{I\times J}(f(t)-f(s))\,d\mu_h(s)d\mu_h(t)$. Normalize the latter numerator to a pair law. With $\phi(t)=1/(h-t)$ and $E_M$ the full normalized mass,
\[
 2(\log\lambda)'=-1/(B-h)-E_{\rm pair}(\phi(s)+\phi(t))+E_M\phi .
\]
The $J$ marginal tilts the restricted mass by the increasing positive function $\int_I(f(t)-f(s))\,d\mu_h(s)$. Its covariance with $\phi$ is nonnegative by taking the product of differences on two independent samples. Even before tilting, the restricted mean on $J$ strictly exceeds the overall mean. Local differentiation is dominated because $\phi\le1/(h-C)$, and the original density has an integrable square root at $C$ and decays as $|t|^{-3/2}$ at the other end.

## Limits

The moving weight must have the indicated derivative or a replacement with the requisite order. Overlap of the regions destroys the marginal comparison. I did not check the full inverse geometry or the Green function boundary identification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Two Wilson tori do not have ordered supports for their action distributions. A sign obtained by ordering the energies within each sample would still require comparing the induced pair weights.
