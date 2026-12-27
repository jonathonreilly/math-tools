---
name: A one-sided swap test and a pole obstruction for pinned slabs
does: Use two conditional link variables to bound the probability that a signed slab ratio has no unmatched Fisher singularity near the expansion point.
use_when: A large order of Taylor agreement suggests analytic continuation of a boundary interaction and rare configurations might dominate a uniform obstruction.
kind: counterexample
field: Lattice gauge theory and complex analysis
status: claimed
checked: Codex derived the slab coefficient, the two-link small-ball estimate and the pole test by hand. The arithmetic paper makes no Wilson claim. See the verification record in coverage.md.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L23508-L23649 (Synthetic IV, §48 motivates weighting residues. The Wilson estimates below are derived here using LIBRARY winding-minors and independent-boundaries)
found: 2026-12-27
---

## Statement

**CHECKED · local derivation.** Take the four-dimensional periodic pure SU(2) Wilson law at \(\beta>0\), density proportional to \(\exp(\beta\sum_p\operatorname{tr}(U_p)/2)\) against product Haar probability. The three spatial sides are at least five, their product \(V\), the time period \(2h\) with integer \(h\ge2\). Use the symmetric slab kernel \(K_\lambda=T_\lambda^h\) obtained by integrating time links and intermediate slices, with half of each boundary's spatial weight. Use complex coupling \(\lambda\). Draw opposite slices \((x,y)\) and independently \((x',y')\) from a second copy at the **physical** \(\beta\). Form
\[
 A_\lambda=K_\lambda(x,y)K_\lambda(x',y'),\quad
 B_\lambda=K_\lambda(x,y')K_\lambda(x',y),\quad
 \Gamma_\lambda=\log(A_\lambda/B_\lambda).
\]
The germ starts at zero and the real branch is used on the real ray. Write \(Z_j=\operatorname{Tr} T_\beta^j\), \(m=4h\) and
\[
 S=\sum_{p\ {\rm spatial}}
  (\chi_p(x)-\chi_p(x'))(\chi_p(y)-\chi_p(y')),\qquad
 \chi_p(u)=\operatorname{tr}(U_p(u)).
\]
Then
\[
 \delta=1-Z_{4h}/Z_{2h}^2
    =\mathbb E\big[(1-e^{-\Gamma_\beta})_+^2\big],\quad
 \Gamma_\lambda=S(\lambda/4)^m+O(\lambda^{m+1}),\qquad
 \Pr(|S|\le u)\le (4/\pi)e^{24\beta}\sqrt u\quad(u>0).
 \tag{1}
\]
For a radius \(R>0\) let \(N_R\) be the event that the zeros of \(A_\lambda\) and \(B_\lambda\) match with their full multiplicities in \(|\lambda|<R\). Put \(H_R=48RVh\). Then
\[
 \Pr(N_R)\le \min\left(1,\frac4\pi e^{24\beta}
 \sqrt{\frac{43(m+1)H_R}{2m}}\,(4/R)^{m/2}\right).
 \tag{2}
\]
For every fixed \(R>4\) this goes to zero if \(\beta+\log V=o(h)\). This finds a singularity of the **signed** log derivative with high probability. The [counting argument](jet-pole-count.md) strengthens this to linearly many distinct poles. Neither result controls separation from the positive real segment.

## Why it works

**CHECKED.** The joint law of the four pins has density \(A_\beta^2/Z_{2h}^2\). Swapping \(y,y'\) gives \(B_\beta^2/Z_{2h}^2\). The integral of \(A_\beta B_\beta\) is the four-slab trace. Half the integral of \((A_\beta-B_\beta)^2\) equals the integral of \((A_\beta-B_\beta)_+^2\) by the swap. This proves the first identity, a one-sided form of the affinity in LIBRARY independent-boundaries.

For any kernel write \(\Delta K=A-B\) with the two row and two column arguments above. Direct expansion gives \(\Delta(KL)=(\Delta K)(\Delta L)/2\) by paired convolution. In a single layer subtract each time plaquette factor's Haar mean before expanding by edge sets. A leaf integrates to zero. At fourth order the only surviving nonscalar sets are elementary squares. Orient around the square and apply \(\int U_{ij}\bar U_{kl}=\delta_{ik}\delta_{jl}/2\) four times. Four additional halves in the traces give \(256^{-1}\sum_p\chi_p(x)\chi_p(y)\). The pure scalar with boundary factors has zero minor. Thus \(\Delta T_\lambda/2\) starts at \(\lambda^4/256\) times the projection with orthonormal functions \((\chi_p(x)-\chi_p(x'))/\sqrt2\). Distinct squares have an unshared edge and each character has Haar norm one. Powering this projection, then dividing by \(B_0=1\) in the logarithm, yields (1). This keeps the two ends free in the calculation from LIBRARY winding-minors.

**Two-link test.** In the first replica choose a spatial edge in \(x\) and the edge at the *opposite side* of a fixed spatial square in \(y\). Their spatial projections occur together in just that square. Condition on **all other links of the full fields**. In unit quaternion coordinates \(u_1,u_2\in S^3\) the overlap has the form
\[
 4(a\cdot u_1)(b\cdot u_2)+c\cdot u_1+d\cdot u_2+e,\qquad
 \|a\|=\|b\|=1 .
\]
Multiplication by a fixed unit quaternion and inversion are orthogonal. The other terms are affine in just one of the variables. At most twelve plaquettes change, so the conditional density relative to two independent Haar points is at most \(e^{24\beta}\), including normalization. A unit coordinate of Haar on \(S^3\) has density \(2\sqrt{1-s^2}/\pi\). Under product Haar the chance that \(\|4(b\cdot u_2)a+c\|\le r\) is at most \(r/\pi\) by projection onto \(a\). Otherwise the conditional small interval in \(u_1\) costs at most \(4u/(\pi r)\). Take \(r=2\sqrt u\), then pay the change of measure once. No independence between the time slices is assumed.

**Pole test.** Apply [the weighted correction](matched-fisher-zeros-openai-1225-b.md), derived from the multiplier idea of IV §48, to the four slab factors at \(\lambda=Rz\) with signs \(+,+,-,-\). Each contains \(6Vh\) plaquettes counted with the endpoint halves. On \(|z|\le2\) its log modulus is at most \(12RVh\). On \(N_R\) the derivative of \(\Gamma_{Rz}\) is holomorphic in the unit disk. The area estimate with \(W=1\) gives
\(m|S|(R/4)^m\le43(m+1)H_R/2\).
Apply (1). This coefficient argument needs no real query inside the disk. **CITED** IV uses its own earlier continuation and divisor theorems for its arithmetic application. None are assumed for Wilson slabs.

## Limits

**CHECKED · failure even after averaging.** In the same estimate take any \(R>\beta,\ t=\beta/R\) and any admissible multiplier \(W\) removing *all* unmatched poles. These choices may depend on the pins. Write \(b=\min_{[0,t]}|W|>0\). The error allowance \(E=43H_Rt^m/(b(1-t))\) obeys
\[
 E\ge\frac{2m}{m+1}\frac{|S|}{1-t}(\beta/4)^m
\]
by extracting the coefficient of degree \(m-1\) of \(W\Gamma'_{Rz}\), with the derivative taken in \(z\). Hence \(\Pr(E<1)\le(4/\pi)e^{24\beta}(4/\beta)^{2h}\). Along \(\beta\to\infty,\ \beta=o(h)\), the clipped upper estimate \(\mathbb E\min(1,E^2)\) tends to one. This refutes the usefulness of **this allowance** after full removal on linear disks. No lower bound for \(\delta\) follows. The actual signed sum, a nonlinear chart or a sharper estimate could behave differently.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open for partial removal.** Keep the signed correction \(C\) in (1) of [matched-fisher-zeros](matched-fisher-zeros-openai-1225-b.md). Only the positive side matters. If \(\Gamma_\beta\le\Re C+E\) except on an event of probability \(p\), then \(\delta\le p+\mathbb E[1_{\rm good}\min(1,(\Re C+E)_+^2)]\), with the latter integral **unconditional** on the good set, including its indicator. Target \(1/502\) for this bound at \(2h=D\) and spatial sides \(2D\) using the single-shape test (work file, not in this library). Test the four shapes there for the exact owner target. Taking absolute values of the negative part defeats the one-sided saving. Full removal failed above. No bound on the remaining signed correction or SU(2)-specific gap estimate was obtained.
  **CHECKED · a finite test with no unknown error constant.** Choose a deterministic \(2\beta<R<3\beta\) avoiding circle zeros almost surely. Almost every radius works by Fubini and discreteness of zeros for each pin. Use formula (2) of [matched-fisher-zeros](matched-fisher-zeros-openai-1225-b.md) on \(A_{Rz},B_{Rz}\) with unit weights and
  \[
   k=\max(1,\lceil\log_2(192000\beta Vh)\rceil)\le4h
  \]
  in place of its order parameter. If this last inequality fails the stated test does not apply. Denote the signed correction by \(S_k^{\rm pole}\). Each product has log modulus at most \(12RVh\) on the unit circle and log value at least \(-12\beta Vh\) at the query. Hence
  \[
   |\Gamma_\beta-S_k^{\rm pole}|\le192\beta Vh\,2^{-k}\le1/1000 .
  \]
  The logarithmic terms need the entire interior divisor even though there are only \(k-1\) inverse moments. The following **sufficient** conditions follow by bounding the positive squared loss by one on the bad event and by the squared positive envelope elsewhere.

  | Goal | Signed upper threshold | Maximum probability of exceeding it | Resulting bound on \(\delta\) |
  |---|---:|---:|---:|
  | One shape for J2 | \(1/32\) | \(1/1250\) | \((1/32+1/1000)^2+1/1250<1/502\) |
  | Each of the four shapes | \(1/50\) | \(1/5000\) | \((1/50+1/1000)^2+1/5000<1/1501\) |

  **CHECKED · conversion.** For a positive semidefinite transfer with top eigenvalue \(\lambda_0>0\) put \(x=Z_D/\lambda_0^D-1\), \(y=Z_{2D}/\lambda_0^{2D}-1\). Excited weights lie in \([0,1]\), so \(y\le\min(x,x^2)\). The single-shape threshold gives \(501(1+x)^2\le502(1+y)\), first \(501x\le1\) and then \(1004x\le(1+x)^2\le1+3x\). Thus \(\log(1+x)\le1/1001\). **CITED** the lattice implication of \(\log(1+x)\le1/1000\) on this shape is Lemma J2(b), LANE snapshot unwind-20261224, Appendix G.1. For the direct four-shape test, double the axes successively at the same coupling. The four terms \(-\log(1-\delta_i)\) occur with weights \(8,4,2,1\). Each is at most \(1/1500\), giving the requested \(1/100\).

  **ARGUED · open.** The thresholds are choices, with no evidence that the Wilson laws satisfy them. The earliest useful check is whether one can control the signed logarithmic terms independently of the unknown target. Evaluating them through the same four partition functions would be circular.

- **ARGUED · Fisher zeros at the three-dimensional Ising transition, untested.** A similar minor could detect failure of pole matching. The two-link probability step needs replacement for discrete spins.
