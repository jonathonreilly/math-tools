---
name: Cancellation of a conditional phase over two layers
does: Construct two equivalent full circuit steps whose local gate logarithms have different fermion degree.
use_when: A gate phase depends on a neighboring control and all controls together tile the bonds.
kind: counterexample
field: Quantum circuits
status: proved
checked: Reader verified the layer identity and the conditional scalar term by hand
source: https://arxiv.org/pdf/2612.40866 §II A–D, pp. 3–7 and Fig. 1
found: 2026-12-26
---

## Statement

PROVED. On an even periodic chain of at least six qubits use the projector $C_j=(1-Z_{j-1}Z_{j+1})/2$. For a one-qubit gate $V$ apply $I-C_j+C_jV_j$ on all even sites and then all odd sites. Call the product $U(V)$. For a transverse rotation $R=\exp[-i\theta(\cos\alpha\,X+\sin\alpha\,Y)]$ and $Z_e=\prod_{j\ {\rm even}}Z_j$,
$$U(RZ)=Z_e U(R) Z_e.$$
For $R$ the chosen traceless rotation generator under $C_j$ is quadratic in Jordan–Wigner Majoranas with string along the rotation axis (boundary terms in a fixed parity sector). For $RZ$ every Hermitian gate logarithm $H$ with $e^{-iH}=RZ$ has scalar part $\mathrm{tr}(H)/2=\pi/2\bmod\pi$. Under the control it contributes an unavoidable two-neighbor term. The local generator fails the uniform-axis quadratic criterion of §II C.

## Why it works

CHECKED. A controlled $Z_j$ under neighbor XOR gives the product of the two adjacent controlled-Z bonds. Each sublattice contributes exactly the same involution $S$ of all bonds. Thus the product is $R_o S R_e S$, where $R_o,R_e$ are the controlled rotation layers. Conjugation by $S$ multiplies the transverse generator by $Z_{j-1}Z_{j+1}$, equal to $-1$ on the active control. This reverses the even layer, as does $Z_e$, which commutes with the odd layer.

CHECKED. The scalar follows from determinant $-1$. A uniform Jordan–Wigner string must align with the nonzero on-site vector to give an even quadratic local term. With a transverse string $Z_{j-1}Z_{j+1}$ retains the intervening pair and is quartic. A longitudinal component of the axis instead gives a six-Majorana component from the three-site term. These are distinct Pauli strings.

## Limits

This distinguishes local logarithms and a specified fermionization. It does not exclude all hidden integrability or prove chaos. The paper's level-spacing tests are numerical. Fractional steps do not inherit the bond cancellation.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Useful warning against inferring local generators from a single unitary step. The positive Euclidean transfer matrix has no analogous arbitrary logarithm phase. No direct use.
