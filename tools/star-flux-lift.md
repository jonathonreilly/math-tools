---
name: Vertex averaging by dual fluxes
does: Lift a mismatch of scalar patch coefficients to a local vector correction that commutes with gradients.
use_when: Point values or path integrals are unavailable on L² data and patches meet at a high-valence vertex.
kind: local-to-global
field: Finite element exterior calculus
status: proved
checked: Hand derivation of flux matching, the end cases and the common offset by the reader
source: https://arxiv.org/pdf/2612.40761 §5.3 and Lemmas 7.26–7.28, pp. 29–30 and 50–51
found: 2026-12-26
---

## Statement

PROVED (vertex part, in local notation). Partition a planar Lipschitz star into $K\ge1$ Lipschitz patches in fan or cyclic order. On patch $s=0,\ldots,K-1$ take two $H(\mathrm{div})$ fields $F_s^+,F_s^-$ with $-\mathrm{div}F_s^\pm=\theta_s\in L^2$. Only the outgoing, respectively incoming, side may have nonzero normal trace. In **outward** conventions the profiles of $F_s^+$ and $F_{s+1}^-$ on their shared side agree. Cut the cycle at the last side. For any $\beta_s\ge0$ summing to one put
$$a_{rs}=1_{r\le s}-\sum_{j=0}^s\beta_j,\quad a_{r,-1}=0,\qquad
G_r|_s=a_{rs}F_s^+-a_{r,s-1}F_s^-.$$
Then $G_r$ has zero external flux and belongs to global $H(\mathrm{div})$. For $\Phi(u)_r=\int G_r\cdot u$ and $c_s(f)=\int_s\theta_s f$,
$$\Phi(\nabla f)=c(f)-{\bf1}\,\beta^Tc(f)\quad(f\in H^1).$$
Thus every mismatch operator $M$ killing the constant vector satisfies $M\Phi\nabla=Mc$. For broken scalar vertex basis synthesis $L$, use $\nabla_{\rm pw}LM\Phi$ on vector data to commute with the scalar correction $LMc$.

## Why it works

CHECKED by hand. Opposite coefficients cancel the outward fluxes. The last coefficient is zero, so both the open fan and the cut cycle work, including $K=1$. Differencing consecutive cumulative coefficients gives $\delta_{rs}-\beta_s$. Integration by parts now removes the derivative without a vertex evaluation. The source uses tensor-product duals mapped with flux preservation and subtracts duplicated edge endpoints separately.

## Limits

CHECKED. Each $|a|\le1$, hence $\|G_r\|_2^2\le2\sum_{s,\pm}\|F_s^\pm\|_2^2$. This alone gives no valence-independent bound or curl identity. I did not verify the complete spline stability or curl proof.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Possible linearized blocking correction only. On a loop with nontrivial adjoint holonomy test whether transported endpoint offsets still coincide. A surviving mismatch kills this extension. Ordinary gradients also work for U(1). No gap estimate, untested.
