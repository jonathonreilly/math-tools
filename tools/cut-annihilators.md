---
name: Tensor witnesses from cut-specific projector spans
does: Detect genuine multicopy entanglement by linear algebra on a single-copy support.
use_when: A positive decomposition may change its bipartition between terms and may entangle copies inside each laboratory.
kind: algebraic
field: Quantum information
status: proved
checked: CHECKED by Codex by the support and polarization argument and contraction on separate copies.
source: https://doi.org/10.5281/zenodo.25645482 §3.1, Lemmas 1–2, Corollary 1 and §3.2, Eq. (9), pp. 2–3.
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\rho\) be a density matrix on three finite-dimensional complex systems, \(S=\operatorname{ran}\rho\). For each cut \(i=A,B,C\) against the other two, put
\[
 L_i=\operatorname{span}_{\mathbb C}\{|v\rangle\langle v|:\ v\in S\text{ is product across }i\}\subset\operatorname{End}(S).
\]
Group the \(n\) copies of each laboratory together. If \(\rho^{\otimes n}=\sum_i Q_i\) with \(Q_i\ge0\) separable across its respective grouped cut, then \(Q_i\in L_i^{\otimes n}\). In particular, if \(\rho\) lies outside all three spans, three copies cannot be biseparable. Under the same exclusion, biseparability of two copies requires \(\rho\in L_i+L_j\) for each distinct pair.

## Why it works

**CHECKED.** Positivity forces each pure component into \(S^{\otimes n}\). For a grouped product vector each one-copy reduction has rectangular support \(U_j\otimes V_j\subset S\). The vector lies in the tensor product of those supports since every complementary projection has zero squared norm. By polarization the full endomorphism space on each rectangle is spanned by projectors on product vectors there. This proves the span constraint even for entangled copies within a laboratory.

Choose \(h_i\) vanishing on \(L_i\) with \(h_i(\rho)=1\). Their tensor product kills every cut contribution but takes value 1 on the target. For two copies, a functional killing \(L_i+L_j\) but not \(\rho\) would leave a nonzero multiple of \(\rho\) in the remaining span on the second copy.

## Limits

These are necessary linear conditions. Membership need not give a positive decomposition. The paper also proves separability on cut \(i\) if \(\rho\in L_i\) and the complementary marginal has rank at least \(\dim S\). In a product basis of the support the complementary vectors are then independent and product superpositions can mix only parallel first factors. The full rank-three case split and rank-four family have not been independently verified.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct application. Faithful local densities give full projector spans and no annihilator.
- Multipartite entanglement activation (2026-12-28), ARGUED. Use a separate copy for each obstructed bipartition or group several cuts under one vanishing functional. The test fails as soon as a required span contains the target.
