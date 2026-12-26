---
name: Outward bins for an orientation second moment
does: Transfers a tilted sphere estimate to a randomly rotated discrete orbit without differentiating the tilted kernel.
use_when: Two replica integrals share a rapidly increasing pair weight and differ only in the overlap law.
kind: comparison
field: Random matrices and statistical mechanics
status: proved
checked: Codex checked the orbit identities, both parities, local errors and exponents by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-slowing-down-in-the-Sherrington-Kirkpatrick-model-September-24-2026/paper.pdf §5, cubic deficit and conditional partition concentration
found: 2026-12-22
---

## Statement

**PROVED.** Let $\Lambda_n$ be deterministic real symmetric, $O$ Haar orthogonal, and $I$ the uniform cube average of $\exp(x^TO\Lambda_n O^Tx/2)$ on $\{\pm1\}^n$. Let $S$ be the uniform average of $\exp(u^T\Lambda_n u/2)$ on the sphere of radius $\sqrt n$. For a uniform orthogonal pair $U,V$ of that length write $A=U^T\Lambda_n U$, $D=V^T\Lambda_n V$ and
\[
 M(q)=E\left[e^{(A+D)/2}\cosh(q(A-D)/2)\right].
\]
It suffices that for $q_0=n^{-7/24}$ and all grid points $q=-1+2j/n$ with $|q|\ge q_0$,
$M(q)/S^2\le Cn^2\exp[n(q^2/2-c|q|^3)]$
for fixed $c,C>0$. Then $E_O(I/S-1)^2=o(1)$. A set of tilted spherical probability $o(1)$ has tilted cube probability $o_P(1)$ when pulled back by $O^T$. The set can depend on the spectrum.

## Why it works

**CHECKED.** Rotate the normalized sum and difference of two replicas. Exchangeability gives the cosh, so $M$ increases with $|q|$. At coincident or opposite points use the continuous endpoint formula. Thus $EI=S$, $EI^2=\sum p(q)M(q)$ with binomial overlap mass $p$, and $S^2=\int fM$ with spherical overlap density $f(q)\propto(1-q^2)^{(n-3)/2}$. Chernoff and the deficit leave $O(n^3 e^{-c n^{1/8}})$ relative tail.

For $\Delta=2/n$, Stirling gives $\log[p/(\Delta f)]=O(n^{-1}+q^2+nq^4)$ in the center. Move each atom a full mesh outwards, using a centered mesh interval at zero. Interiors are disjoint for either parity, gaps harmless. The variation of $\log f$ costs $O(q_0+\Delta)$, while $M$ can only increase. Since $nq_0^4=n^{-1/6}$, the central sum is at most $(1+o(1))S^2$. A restricted first moment and the concentrated denominator finish the transfer.

## Limits

A quadratic bound with zero margin fails to pay for the tail. The paper gets $c=1/24$ from spherical saddle derivatives on its good spectral event. I did not check the full random tridiagonal estimates. The result needs Haar orientation conditional on the spectrum.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · failed for direct substitution.** The Wilson action is invariant under site gauge changes, which preserve many loop traces at fixed scalar overlap. Check whether two orbit pairs with equal overlap have different plaquette energies before assuming a scalar pair kernel. Haar link integration alone gives no such reduction.
- **ARGUED · Critical spin glass universality (2026-12-22) · untested beyond Haar.** For non-Gaussian couplings first test relative two-replica comparison on the central bins. Weak convergence of eigenvectors alone is insufficient.
