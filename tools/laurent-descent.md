---
name: Canceling a trace anomaly with Laurent primitives
does: Construct two-forms on overlaps whose coboundary is a prescribed matrix trace cocycle.
use_when: Transition matrices have a common stable frame on torus charts and composition incurs a trace correction.
kind: algebraic
field: Algebraic geometry and vertex algebras
status: proved
checked: CHECKED the product sign, nonconstant-mode contraction and triple identity by hand. Used the cited K-theory input and did not check all chiral relations.
source: https://arxiv.org/pdf/2612.39985 §2.3, Lemma 2.3 and Theorem 2.4, pp. 5–6
found: 2026-12-26
---

## Statement

PROVED. On each complex algebraic torus chart take $P_i\in GL_N(\mathbb C[z_1^{\pm1},\ldots,z_m^{\pm1}])$, expressed relative to one common frame on overlaps. Write $A_i=P_i^{-1}dP_i$, $H(P)=\mathrm{tr}((P^{-1}dP)^3)/3$ using wedge products. Regular $B_i$ exist with $dB_i=H(P_i)$. For $G_{ij}=P_iP_j^{-1}$ define
$$C_{ij}=\mathrm{tr}(A_i\wedge A_j)+B_i-B_j.$$
Then $dC_{ij}=H(G_{ij})$ and
$$C_{ij}+C_{jk}-C_{ik}=\mathrm{tr}(G_{ij}^{-1}dG_{ij}\wedge dG_{jk}G_{jk}^{-1}).$$
In particular $C_{ij}$ is closed when $(G_{ij}^{-1}dG_{ij})^2=0$. An upper triangular block extension with constant identity lower block leaves both trace formulas unchanged.

## Why it works

CHECKED. For $\theta=P^{-1}dP$ and $\rho=dQ\,Q^{-1}$ one has $d\theta=-\theta^2$, $d\rho=\rho^2$, whence $H(PQ)-H(P)-H(Q)=-d\,\mathrm{tr}(\theta\wedge\rho)$. The fourth-power trace vanishes by cyclic signs. The de Rham class is additive and stable. CITED fundamental theorem for regular Laurent rings gives $K_1=R^\times$ via determinant over $\mathbb C$. Diagonal units give zero, so the class vanishes.

In a log-coordinate expansion $H=\sum z^m h_m$ the constant term is therefore zero. For each remaining term choose $v_m$ pairing to one with $\mu_m=\sum m_i d\log z_i$. Closedness gives $\mu_m\wedge h_m=0$, so $B=\sum z^m\iota_{v_m}h_m$ works. The triple formula follows by expanding $\mathrm{tr}((A_i-A_j)\wedge(A_j-A_k))$. In the paper the frames come from adjoining a right inverse of a Jacobian to a tangent basis. Half the resulting correction cancels the composition error of the chiral lifts.

## Limits

Invertibility must hold over the Laurent ring. On general charts the cohomology class can survive. Even here closedness on mutation edges does not imply closedness on every overlap.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. Smooth gauge transformations can carry a nonzero winding integral of the three-form, which immediately forbids a global primitive.
