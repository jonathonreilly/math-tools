---
name: Propagation of vanishing overlaps by resolvent comparison
does: Transfer an asymptotically zero matrix overlap to the overlap with an extra local insertion.
use_when: The full energy grows with volume but local commutators stay bounded and removing one interaction preserves positivity.
kind: local-to-global
field: Many-body mathematical physics
status: proved
checked: Codex rederived the resolvent estimate and the order of limits by hand
source: https://arxiv.org/abs/2612.34872 Appendix E, Lemmas E3–E6, pp. 9–10
found: 2026-12-22
---

## Statement

PROVED for Hubbard occupation projections. CHECKED sufficient hypotheses abstracted here. Along a sequence of finite matrix spaces with Hilbert–Schmidt inner product let \(L\) be self-adjoint nonnegative, \(N=N^*=N^2\), \(\mathcal N(M)=NMN\), \(u>0\) fixed. Assume both \(R_b=(I+t(L+b\mathcal N))^{-1}\), \(b=0,u\), preserve the PSD cone for every \(t>0\). Suppose \(X,Y\succeq0\) have bounded Hilbert–Schmidt norms and \(\langle X,LX\rangle+\langle Y,LY\rangle\to0\). If \(\mathcal T(M)=AMA^*\) and both \(\mathcal T,[L,\mathcal T]\) have uniformly bounded operator norms, then
\[
\theta(A)=\operatorname{tr}(XAYA^*)\to0
\quad\Longrightarrow\quad \theta(NA),\theta(AN)\to0 .
\]

## Why it works

CHECKED. Write \(B_b=[L,\mathcal T]+b\mathcal N\mathcal T\). Multiplication by the two inverse denominators gives \(\mathcal T R_0-R_b\mathcal T=tR_b B_b R_0\). At fixed \(t\), \(R_0X-X,R_0Y-Y=o(1)\) by \((s/(1+s))^2\le s\). Pair with \(X,Y\). At \(b=0\) the commutator pairing is \(o(1)\). At \(b=u\) drop the subtracted nonnegative pairing \(\langle X,R_u\mathcal T Y\rangle\), leaving an upper bound \(o(1)\) on the left. Replacing \(R_uX\) by \(R_0X\) costs at most \(tu\|X\|_2\) before pairing with \(B_uR_0Y\). Thus \(u\limsup\theta(NA)\le Ctu\) with \(C\) independent of \(t\). Send \(t\) to zero last. Exchange \(X,Y\) and take the adjoint map for the right insertion.

In the paper \(L(M)=TM+MT-U\sum_i N_i M N_i\), after energy centering. Deleting one negative term leaves nonpositive cross terms between orthogonal PSD matrices. Testing the resolvent equation against the negative part of its solution proves cone preservation.

## Limits

Hilbert-space nonnegativity alone does not imply cone preservation. A growing commutator or an uncontrolled number of insertions destroys this qualitative argument. The fermion rotations and the complete no-order theorem were not independently checked.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), open. Try a reflected half-space matrix representation for low-energy pairs with an individual nontrivial character channel removed. Test cone preservation on orthogonal rank-one PSD inputs first, then bound the commutator in physical units. Failure of either test kills this transfer. Even success for fixed words would require a quantitative argument for growing loops and a group-sensitive step.
