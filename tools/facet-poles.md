---
name: Taylor face corrections to singular parametric integrals
does: Restore missed Laurent terms after expanding a dimensionally regulated integral under iterated finite-part integration.
use_when: A positive-denominator Euler integral has overlapping endpoint or power divergences.
kind: multiscale
field: Perturbative quantum field theory
status: claimed
checked: Assistant checked a power divergence, pivot vanishing and a failure of the ancillary single-ray residue assertion
source: https://arxiv.org/pdf/2612.37029 §§2,4.6,5–6 pp. 4–5,13–23 and https://arxiv.org/src/2612.37029v1/anc/facet_formula_proof.pdf Thm 2.4, §§5–9,11
found: 2026-12-29
---

## Statement

ARGUED. The source claims the following general formula. A local proof repair is given below, with other inputs still to be verified. On the positive orthant take \(f=x^{\alpha}\,Q\prod_a P_a^{-c_a}\) with logarithmic measure \(\prod_i dx_i/x_i\). The \(P_a\) are Laurent polynomials with positive coefficients, \(Q\ne0\) Laurent with polynomial coefficients in \(\epsilon\) of either sign. The vector \(\alpha\) and scalars \(c_a\) are affine in \(\epsilon\) with integral constant parts and complex slopes. Use the meromorphic sector continuation of the integral. Take a finite complete simplicial rational fan on whose cones each minimum \(m_P(r)=\min_{u\in\operatorname{supp}P}u\cdot r\) for the denominators is linear. For each primitive ray \(r\), write
\[
 \alpha\cdot r + m_Q(r)-\sum_a c_a m_{P_a}(r)=-k_r+b_r\epsilon .
\]
Require \(b_r\ne0\) when \(k_r\ge0\). Fix integration order \(1,\ldots,n\). For each cone \(C\) put its ray rows into a matrix \(R\). Take pivot columns \(J\) by elimination **from the right**. Form
\[
 f_C=\left[\prod_{r\in C(1)} t_r^{k_r}\right]
 f\left(x\prod_r t_r^r;\epsilon\right)\prod_r t_r^{k_r-b_r\epsilon}.
\]
Here the coefficient acts on the entire normalized product. Set \(f_C=0\) if any \(k_r<0\). The proposed Laurent series is
\[
 \sum_C \frac{|\det R_{:,J}|}{\prod_{r\in C(1)}(b_r\epsilon)}
 \operatorname{Reg}\int_{x_J=1} [\text{Taylor series in }\epsilon\text{ of } f_C]\prod_{i\notin J}\frac{dx_i}{x_i}.
\]
Include the zero cone (original integrand, factor 1). Reg means integrate each coefficient in the inherited order using endpoint differences of the constant terms of primitives in powers and logs. To degree \(m\) expand a dimension-\(d\) cone term through \(m+d\).

## Why it works

PROVED in the main text for the one-dimensional correction. CHECKED. For \(f=x^{-1+\epsilon}/(1+x)\), the zero-end ray needs Taylor order one, giving \(-1/\epsilon\). Independently its beta integral is \(\Gamma(\epsilon-1)\Gamma(2-\epsilon)\), with that residue. Taking only the leading term gives the wrong sign. For many variables, sector monomials yield the determinant Jacobian. In the ancillary decomposition a proper extension of a face has a largest new pivot. Expanding first in \(\epsilon\), then with Mellin radii increasing in coordinate order, every denominator using that pivot gives a negative power of it and the holomorphic residual omits it. Thus the ordered constant term of that contribution is zero.

CHECKED (gap in ancillary §5.2, pp. 9–10, Prop. 5.5(b)). Take \(f=x^\epsilon\), \(Q=1\), no denominators, rays \(+1,-1\). Both are singular with slopes \(1,-1\), meeting (G). With Mellin shift \(\delta\) the two half-line continuations are \(1/(\epsilon+\delta)\) and its negative. Their sum is zero. The asserted residue for the positive ray alone is 1. Distinct rays can give the same hyperplane. Equivalently take matching numerator and denominator \(1+x\) to have a nontrivial denominator fan.

CHECKED, conditional repair of the pole cancellation in §7. Assume the sector representation (5.2), Taylor residue lemma 5.2, compatible face restrictions and transitive determinant identities of §§3–4. At any face \(\tau\), group **all** singular one-ray extensions \(\sigma=\tau+r\) whose reduced forms are \(L_r=a_r L\), \(a_r\ne0\). In any one containing simplicial sector the directions modulo \(\tau\) are independent, hence at most one such factor occurs. At a generic point of \(L=0\) the total pole is at most simple. Multiplying by \(L\) and restricting there, the sectors of this group give exactly
\[
 \left.L\Phi_\tau\right|_{L=0}=\sum_{\sigma=\tau+r\text{ in group}}
 \frac{d_{\sigma/\tau}}{a_r}\Phi_\sigma .
\]
Here \(d_{\sigma/\tau}\) is the absolute section Jacobian, and \(\Phi_\sigma\) is the face Mellin transform in the remaining coordinates. Proportional forms have the same pivot, so these restrictions use the same free variables.

Descend over the face dimensions. In the subtraction \(\sum_{\nu\supsetneq\tau}\mathrm{Vol}_{\nu/\tau}\Psi_\nu\) defining \(\Psi_\tau\), all \(\Psi_\nu\) are already holomorphic. Only cones containing a grouped extension contribute a residue, each once. For each such \(\sigma\), the residue is
\[
 \frac{d_{\sigma/\tau}}{a_r}\sum_{\nu\supseteq\sigma}\mathrm{Vol}_{\nu/\sigma}\Psi_\nu
 =\frac{d_{\sigma/\tau}}{a_r}\Phi_\sigma
\]
by transitivity and the recursion, where the volumes are the relative determinant divided by the corresponding product of reduced forms. Thus principal parts cancel on each distinct hyperplane. After taking a common denominator with each distinct form just once, its factors all divide the numerator, giving holomorphy also at intersections. This repairs the pole argument conditional on the listed inputs. The two cone corrections in the example cancel, so the example leaves the final formula open.

## Limits

CITED. The main paper's shortcut (93) assumes compatible reductions without duplicate rows. The ancillary extension uses a fan, not arbitrary subsets of facets. I did not certify all quotient-fan steps, the Mellin inversion estimates of Thm 6.5 or the implementation. Ancillary §11 explicitly leaves analytic premises to the user of its Lean theorem. I did not run external code. Denominators with interior zeros are outside scope.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, open for short-distance coefficient matching. Try a single Euclidean diagram with common regulators and counterterms on both volumes. First verify positive polynomial denominators and cancellation of pole coefficients including lower-dimensional faces. Failure of either invalidates the shortcut. Finite perturbative agreement cannot by itself produce a fixed physical gap.
