---
name: Separating linear and metric structure in a weighted graph space
does: Convert a completely continuous Hilbert correction into a bi-Lipschitz pair distinguished by a linear block subspace.
use_when: The metric map controls only a readout and the linear obstruction is visible on weakly null sequences.
kind: counterexample
field: Banach space theory
status: proved
checked: Codex checked the disjoint-block lower-bound contradiction and distortion accounting.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lipschitz-Equivalent-Separable-Banach-Spaces-Need-Not-Be-Linearly-Isomorphic-September-24-2026/paper.pdf §§2–3, graph obstruction and criterion, §6, assembly
found: 2026-12-26
---

## Statement

PROVED. For a bounded linear $Q:A\to H$ use
$$
 Z_Q=\{s=(s_i):\sum_{i\ge1}2^{-i}\|s_i\|<\infty,\ (Qs_i)\in c_0(H)\},\qquad
 \|s\|=\max\{\sum 2^{-i}\|s_i\|,\sup_i\|Qs_i\|\}.
$$
Here $c_0(H)$ consists of norm-null sequences with supremum norm. If E is real weakly sequentially complete and $q:E\to U$ bounded linear sends weakly null sequences to norm-null ones, then $Z_q$ contains no linear isomorphic copy of $c_0(\ell_2)$.

For the metric application take separable real Hilbert U, $M=U\oplus_2\ell_2$, and a pointed bijection $h:M\to U$ with two-sided constants $0<a\le b$. Let $E=\mathcal F(M)$ be the closed span of evaluations $\delta_x$ in the dual of real Lipschitz functions vanishing at zero with Lipschitz norm. Take $q\delta_x=h(x)-\pi_Ux$ and assume q completely continuous. For $Q_1(e,v)=(qe,v)$ on $E\oplus_1\ell_2$, $Z_{Q_1}$ contains $c_0(\ell_2)$ isometrically but is bi-Lipschitz to $Z_q$. Forward and inverse bounds are
$$
 \max(1+\max(\|q\|,1),b),\qquad \max(1+2\|q\|/a,1/a).
$$

## Why it works

CHECKED. If S embeds the block space with lower constant c, restrict its output readout to block n, obtaining $T_n:\ell_2\to c_0(U)$. Every fixed output coordinate tends to zero on an orthonormal sequence. A subsequence admits approximations on successive disjoint coordinate intervals with errors $2^{-j}$, by first making a fixed head small and then cutting the tail. Its first N images sum to norm ≤ $\|T_n\|+1$ while the input sum has norm $\sqrt N$. Choose unit $v_n$ with $\|T_nv_n\|\le c2^{-n-1}$. On the scalar copy $(a_nv_n)$, the readout norm is at most half the required lower bound. Thus the weighted component embeds $c_0$ into $\ell_1(E)$, impossible by weak sequential completeness.

PROVED. Use [the correction lift](correction-lift.md) with $B(e,v)=e+\delta_{(qe,v)}$ coordinatewise. The identity $qB=hQ_1$ controls both the supremum and the vanishing condition. The sum norm controls the weighted part. The v-only copy has graph norm exactly the supremum. CITED. The Hilbert free space is weakly sequentially complete.

## Limits

This excludes the block-valued space. Ordinary $c_0$ needs a separate argument. For $a=24/25,b=26/25,\|q\|\le51/25$ the bounds are $76/25,21/4$. I did not rebuild the external completeness theorem.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. A summable weighting can hide modes at large index that enter the physical trace with full multiplicity.
