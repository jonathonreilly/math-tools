---
name: Phase locking in a weighted defect space
does: Reduce normality in a nonstandard inner product to equality of squared phases on connected blocks.
use_when: A finite defect model gives a diagonal phase times a resolvent and the inverse Gram matrix is easier to inspect.
kind: rigidity
field: Operator theory
status: proved
checked: Codex verified the weighted adjoint and the direct commutator reduction independently.
source: https://arxiv.org/pdf/2612.41183v1, pp. 8–14, Lemma 3.1 and proof of Theorem 1.1, (3.14)–(3.16)
found: 2026-12-26
---

## Statement

PROVED necessity in the paper. CHECKED equivalent matrix test. Let \(K\) be Hermitian positive definite, \(C\) positive diagonal, \(D=\operatorname{diag}(\zeta_j)\) unitary, \(R=(I+KC)^{-1}\). In the metric \(\langle x,y\rangle=y^*CRx\), \(DR\) is normal iff \(D^2\) commutes with \(K^{-1}\). Equivalently, \(\zeta_j^2\) is constant on every component of the graph with edges \((K^{-1})_{ij}\ne0,\ i\ne j\). With distinct phases a connected block has size at most two and a pair must be antipodal.

## Why it works

\(G=CR=(C^{-1}+K)^{-1}>0\) and \(R^*C=CR\). Thus \((DR)^*G=GD^*R\). Cancel the invertible right factor in the normality equation to get \(DRD^*=D^*RD\). CHECKED multiply on the left and right by \(D\), then invert the commuting resolvent, discard \(I\) and cancel \(C\). This avoids tracing zeros through two inversions.

In the source, evaluation on the boundary atoms identifies the defect quotient with this metric, \(K\) their kernel Gram matrix and \(C\) their masses. A cyclic subnormal model gives a diagonal operator on the quotient. A CITED nonzero off-diagonal pairing for the dual interpolation functions makes the graph connected.

## Limits

The defect metric matters. The matrix converse alone gives no subnormal dilation. I did not reprove the cited interpolation pairing or the antipodal subnormality construction.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct use. Self-adjoint transfer already has real spectrum. Squared phase locking leaves moduli arbitrarily close to one.
