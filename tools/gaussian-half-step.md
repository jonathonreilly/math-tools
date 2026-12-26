---
name: A positive Gaussian half step for odd Wilson periods
does: Represent a doubled partition ratio by a short-ring pair even when the opposite cut passes through a bond.
use_when: A correlation or deletion bound requires nonnegative factors on half periods and the transfer operator square root has no known positive kernel.
kind: construction
field: Integral operators and lattice gauge theory
status: claimed
checked: Codex derived the Gaussian and Haar integrations and rectangular overlap formula by hand. Lean checked a period-three example and integer identities in ../work/HalfStep.lean.
source: Independent extension of guard-compression.md after https://arxiv.org/pdf/2612.41194v1, §§III–IV, pp. 24–33. That paper does not discuss Wilson kernels.
found: 2026-12-26
---

## Statement

CHECKED by hand. Take a finite spatial lattice with oriented representatives of its links \(e=ij\), compact matrix group \(G\subset U(m)\), Haar probability, untwisted Wilson factors \(\exp(\beta(\Re\operatorname{tr}U_p/m-1))\), \(\beta\ge0\). Write \(x\) for a spatial configuration and \(M(x)\) for the square root of the product of spatial factors. Equip matrices with real inner product \(\langle a,b\rangle=\Re\operatorname{tr}(a^* b)/m\), so group elements have norm one. Write \((h x)_e=h_i x_e h_j^{-1}\) for a vertex gauge transformation.

Let \(z_e\) be independent standard Gaussian vectors in this real inner product space, with joint law \(\gamma\). Define the nonnegative kernel from Gaussian to slice variables
\[
 B(x,z)=M(x)\int_{G^{\rm vertices}}
 \prod_e \exp\!\left(\sqrt{\beta}\langle z_e,(h x)_e\rangle-\beta\right)\,dh .
\]
If \(T\) is the transfer kernel with temporal links integrated and spatial weights split evenly, then \(BB^*=T\). For integer \(D\ge3\), \(Z_D=\operatorname{Tr} T^D\), put
\[
 A_D=Z_D^{-1/2}
 \begin{cases}
 T^k,&D=2k,\\
 T^k B,&D=2k+1 .
 \end{cases}
\]
The joint density of two opposite points on the expanded periodic ring is the **entrywise** square of \(A_D\) against the two respective reference laws. For every parity,
\[
 \operatorname{Tr}[(A_D A_D^*)^2]=Z_{2D}/Z_D^2.
\]
The expanded ring alternates original slices with Gaussian layers. In the odd case one observation is an original slice and the other is Gaussian.

## Why it works

CHECKED. For fixed \(h,h'\) and each link, Gaussian integration contributes
\[
 \exp\big(\tfrac\beta2\|(h x)_e+(h'y)_e\|^2-2\beta\big)
 =\exp\big(\beta(\langle x_e,((h^{-1}h')y)_e\rangle-1)\big).
\]
The temporal links \(u_i=h_i^{-1}h'_i\) are independent Haar before weighting. Their plaquettes have exactly this real normalized trace by cyclicity and reversal. This also recovers the **joint** Wilson law including temporal links if the two half-link gauge variables are saved and \(u\) is read out before marginalizing. The diagonal integral of \(BB^*\) is finite since the full factors are at most one. Thus \(B\) is Hilbert–Schmidt. Multiply alternating kernels around the ring and split into two paths of \(D\) half steps. The paths have identical amplitudes at fixed endpoints. Their product integrates to \(Z_D\) and \(A_D A_D^*=T^D/Z_D\).

CHECKED conditional sampling. For \(D=2k+1\) take slice zero and the layer at \(k+1/2\). Use two guard slices \(a,b\) at times \(j,D-j\) for \(1\le j\le k\). Given these guards the endpoint densities are proportional to
\[
 T^j(a,x)T^j(b,x),\qquad
 (T^{k-j}B)(a,z)(T^{k-j}B)(b,z),
\]
respectively, and the two arcs are independent. For even \(D\) use the two quarter times as guards. If \(D=4j+2\), those times are Gaussian layers and the quarter amplitude is \(T^j B\). The two endpoints then have equal conditional laws as for \(4\mid D\).

CHECKED rectangular deletion bound. Use the actual guard law \(\nu\), independent endpoint draws given the guard, and retained subdensities \(v_g^X,v_g^Y\) bounded by the respective conditional densities. Let their masses be \(w_g^X,w_g^Y\), let \(m_*=\mathbb E_\nu w_g^X w_g^Y>0\), and tilt \(\nu\) by \(w_g^X w_g^Y/m_*\) to \(\widehat\nu\). On its support normalize each subdensity to \(k_g^i=v_g^i/w_g^i\), \(i=X,Y\), with mixture \(r_i=\mathbb E_{\widehat\nu}k_g^i\). For independent \(g,h\sim\widehat\nu\) set
\[
 O_i(g,h)=\int_{\{r_i>0\}} k_g^i k_h^i/r_i,\qquad
 d=\mathbb E (O_X-1)(O_Y-1).
\]
The integrals use the respective reference measures. Each \(O_i\) has mean one. The normalized retained joint density \(\widehat p=\mathbb E_{\widehat\nu}k_g^X k_g^Y\) satisfies
\[
 1+d=\int_{\{r_X r_Y>0\}}\frac{\widehat p^2}{r_X r_Y}\ge1,\qquad
 \frac{Z_{2D}}{Z_D^2}\ge\frac{m_*^2}{(1+d)^2}.
\]
Indeed the first equality follows by Tonelli. For the second bound, \(A_D\ge\sqrt{m_*\widehat p}\) entrywise. Test it between \(\sqrt{r_X},\sqrt{r_Y}\). Hölder on \(\widehat p/(r_Xr_Y)\) under the product law bounds this matrix element below by \(\sqrt{m_*}/\sqrt{1+d}\), as in [guard-compression](guard-compression.md). Its fourth power is bounded above by the fourth Schatten sum. Infinite \(d\) gives only zero. A retained pair of centered unit-variance observables with covariance \(b\) forces \(d\ge b^2\) by Cauchy against their product.

## Limits

The factor \(B\) is rectangular. A Gaussian observation is auxiliary, so a measured correlation of two original spatial slices at unequal distances need not yield the same test. Events to be retained must separate across the two arcs given the guards. A temporal link using gauge variables on both sides of a Gaussian guard may not be assigned to just one arc. Keep marked collars away from the guards. An unbounded Gaussian state space also precludes using compact uniform density bounds without tail estimates.

CHECKED [period-three example](../work/2026-12-25/b15/HalfStep.lean). For counting measures and \(B\) with rows \((2,1,1),(1,2,1)\), \(T=BB^*\) has diagonal 6, off-diagonal 5. The two endpoint factors at fixed guards are \(T(a,x)T(b,x)\) and \(B(a,z)B(b,z)\). Summing over both guards gives \((TB)(x,z)^2\). Lean checks the finite sums and ratio numerator and denominator \(1771562/1332^2\). Independently \(T\) has eigenvalues 11 and 1. This checks the factorization algebra only.

## Tried on

- Yang–Mills (2026-12-26) CHECKED parity restriction removed. Set \(j\) to the nearest integer to \(D/4\) for odd \(D\). The [weak-staple collars](staple-cube-tail.md) fit strictly inside each arc at sufficiently large \(D\), so the bound for deleting them under the periodic law applies. The two guard profiles may differ. The quickest rejection of \(d\le1/3002\) is a retained standardized covariance above \(1/\sqrt{3002}\) in magnitude. ARGUED full overlap control is open. This construction works unchanged for compact U(1).
