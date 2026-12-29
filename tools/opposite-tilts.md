---
name: Paying for a negative tilt at a selected temperature
does: Bound a lower-tail log moment using the easy positive tilt and spatial transport of a response at one intermediate coupling.
use_when: The total signed bond response is positive and sources are sparse enough to route to infinity.
kind: concentration
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by deriving the two slope bounds and the annular summability threshold.
source: https://github.com/david44hello/paper_3d-ising-ordered-phase-mass-gap/blob/b81e481f44bcdc27baa104565f934244045b46ac/paper/3d_ising_ordered_phase_mass_gap_v3.pdf Appendix B.3 Proposition B.7, equations B.10–B.14 and Lemmas B.10–B.12, pp. 36–41
found: 2026-12-26
---

## Statement

PROVED (extracted implication). Write \(\phi_s(b)=\log E_s e^{bX}\) for \(s\in[s_0,s_1]\), \(D_s=\phi_s(u)-\phi_s(-u)\), \(E_sX=nm_s\), \(m_s\) nondecreasing. Suppose \(u=u_0/\sqrt A>0\), \(n\ge1\), \(A>0\), log moments finite and differentiable through \([-u,u]\), \(\phi_{s_1}(u)\le un m_{s_1}+Cu_0^2n\). Require \(0\le D_{s_0}\), \(D_s\) nondecreasing, and nonnegative costs \(c_e(s)\) with \(\int_{s_0}^{s_1}\sum_e c_e(s)\,ds\le D_{s_1}-D_{s_0}\), \(s_1>s_0\). At every \(s\) with
\[
 \sum_ec_e(s)\le(2unm_{s_1}+Cu_0^2 n)/(s_1-s_0)
\]
assume \(\phi_s'(u)-\phi_s'(-u)\le\eta n\sqrt A\), primes in the tilt variable. Then
\[
 \phi_{s_1}(-u)\le-un(2m_{s_0}-m_{s_1})+(\eta+Cu_0)u_0n .
\]

## Why it works

CHECKED. Jensen at the upper endpoint gives the numerator bounding total cost. Choose a point below the average bound. There \(\phi_s'(-u)\ge nm_s-\eta n\sqrt A\), by convexity at zero. Thus \(\phi_s(-u)\le-u\phi_s'(-u)\), while \(\phi_s(u)\ge un m_s\). Transport the resulting lower bound on \(D_s\) to \(s_1\).

PROVED in the paper for its patch setup. The difficult slope hypothesis compares tilted means \(U_x,V_x\) via \(1-V_x/U_x\). The boundary condition at infinity is \(V_x/U_x\to1\). Charge its changes on random outgoing rays to differences of bond means, using a local two-ghost estimate uniform even for rare conditioning. CHECKED the counting step. With \(O(R^a)\) centers within distance \(R\) in block units and charge \(O(R^{-2+\epsilon})\) per center, dyadic costs sum for \(a<2-\epsilon\). The far tail needs a bound without additive error.

## Limits

The abstract comparison does not supply the slope hypothesis. The Ising implementation needs separated patches, bounded self-energy and the cross-covariance budget (B.6–7), and the ordered pure state. I did not audit the current and ray estimates. At \(2m_{s_0}\le m_{s_1}\) the displayed estimate need not give decay.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open test for a Wilson replica observable. Replace the source by a sum of bounded differences between two pairings of transport across sparse patches and test the sign of each plaquette response. An exactly exchange-odd source under an exchange-invariant law has \(D_s=0\), so that choice fails immediately. A genuine boundary bias and control of the ratio gradient would be essential. The ray count alone applies equally to U(1).
