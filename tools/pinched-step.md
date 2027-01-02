---
name: One-sided spectral comparison across resolutions
does: Propagate a bound on mass outside the leading state with a fixed error allowance at every step.
use_when: A finer positive trace has extra directions and the old reference has zero eigenvalues.
kind: decay-and-gaps
field: Operator theory, local adaptation from quantum information
status: conditional
checked: I proved the projection and commutator identities by hand. Lean checked finite diagonal optimization and the scalar iteration in work/Pressure.lean.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental Lemma 7, PDF pp. 50–51, for inspiration only. The one-sided comparison is a local extension.
found: 2026-12-26
---

## Statement

**CHECKED · local extension.** Let \(A,B\) be positive trace-one trace-class operators on a separable Hilbert space. When the spaces differ, embed the old state isometrically first, extending by zero. Let \(P_\lambda\) be the distinct spectral projections of \(B\), including its kernel. Write \(\mathcal D_B A=\sum_\lambda P_\lambda A P_\lambda\) and
\[
 e(A,B)=\mathrm{Tr}\big[(\mathcal D_B A-4B^2)_+\big],\qquad b(B)=1-\|B\|_{\rm op}.
\]
Here \(C_+\) denotes the positive part of a self-adjoint operator. Then
\[
 b(A)\le4b(B)^2+e(A,B),\qquad
 e(A,B)=\sup_{\substack{0\le H\le I\\HB=BH}}\mathrm{Tr}\,H(A-4B^2)
       =\inf_{K^*=-K}\mathrm{Tr}\big[(A-4B^2-[K,B])_+\big]
\]
where \(K\) ranges over bounded operators. Thus any explicit \(K\) and \(R\ge0\) with \(A\preceq4B^2+[K,B]+R\) and \(\mathrm{Tr}R\le1/3025\) suffice for a step. A chain starting with \(b(B_0)\le1/8\) and \(e(B_{i+1},B_i)\le1/3025\) at each step has \(b(B_j)\le1/3003\) for every \(j\ge5\). No summability over the number of steps is assumed.

## Why it works

**CHECKED.** A commuting test sees only the diagonal blocks. The positive spectral projection of the block difference attains the supremum. It pairs to zero with every commutator shown. Conversely on finitely many distinct spectral blocks set \(K_{ij}=A_{ij}/(\lambda_j-\lambda_i)\) for different blocks, zero elsewhere. This bounded skew-adjoint operator cancels their off-diagonal entries. Exhaust the blocks, including the kernel. Compression of \(A\) converges in trace norm, and the diagonal block sum converges in trace norm by positivity. Thus the residual converges to the pinched difference. The trace of the positive part is trace-norm Lipschitz by its variational formula. There is no claim of a bounded limiting \(K\).

Let \(P\) project onto one top unit eigenvector of \(B\), \(Q=I-P\), \(p=\mathrm{Tr}(QA)\). Then \(b(A)\le p\) by the Rayleigh bound. Testing \(Q\) gives \(p\le e+4\mathrm{Tr}(QB^2)\le e+4b(B)^2\). Iterate the upper caps with denominators
\(8,15,55,600,2900,3003,3003\).
Each successive pair \(n,m\) obeys \(m(4\cdot3025+n^2)\le3025 n^2\).

**CHECKED · sharpness and rejection.** For \(b(B)\le1/8\), the top block is one-dimensional and contributes nothing since \(4(1-b(B))^2>1\). Thus \(p-4b(B)^2\le e\le p\). In two dimensions take \(B=\mathrm{diag}(1-b,b)\), \(A=\mathrm{diag}(1-p,p)\), \(p=4b^2+r\le1/2,\ r\ge0,\ b\le1/8\). Then \(e=r\) and the recurrence is exact.

## Limits

**ARGUED.** The source [square-root lemma](sylvester-root.md) treats a different, two-sided cost. Here a block of new states contributes its entire mass if it lies in the kernel of the reference. The unconstrained optimal commutator can be badly conditioned or nonlocal. Near a pure reference the required inequality is almost the full overlap estimate, as the rejection bound shows. Algebra alone does not make a good embedding.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** Apply along an actual sequence of refinements for each of the four rectangles of the [pressure test](../coverage/2026-12-23.md). Use the actual couplings and physical sides. A gauge-equivariant isometry can be tested first by measuring weight outside its range. A value above \(1/3025\) rules out this step irrespective of \(K\). Check also every accessible commuting sector. A symmetry bound that survives unchanged on the massless control needs another selective input.
- **CHECKED · stationary control (2026-12-26), failed as desired.** Identical two-level states with smaller mass between \(1/10\) and \(1/8\) pass the start but fail the step. This is an algebraic test, with no assertion about a particular lattice model.
