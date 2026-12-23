---
name: A projection dilation for overlapping resolvent increments
does: Control the resolvent defect of a sum by separate increments using only incomparable overlaps.
use_when: Directions are indexed by nested sets and a direct sum of their ranges overcounts common modes.
kind: comparison
field: Operator inequalities
status: proved
checked: Codex recomputed compression, cross terms and the Gram bound with a variable threshold.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000206-real-ldc-superpolynomial-length/real-ldc-superpolynomial-length.pdf (§8, pp. 14–15, Lemma 8.1)
found: 2026-12-22
---

## Statement

**PROVED** at \(r=1/2\), with the same argument for \(0\le r<1\). Given positive semidefinite complex \(k\times k\) matrices \(S_I\) indexed by all nonempty subsets of \([q]\), put \(B_I=1+\sum_{L\supsetneq I}S_L,\ T_I=B_I+S_I,\ Y_I=B_I^{-1}-T_I^{-1}\). If
\[
 \sum_{(I,J)\ {\rm incomparable}}\operatorname{tr}(Y_I T_{I\cup J} Y_J T_{I\cup J})\le r^2
\]
over ordered pairs, then
\[
 1-(1+\sum_I S_I)^{-1}\preceq (1-r)^{-1}\sum_I Y_I.
\]

## Why it works

**CHECKED.** Give each \(I\) a private copy of \(\mathbb C^k\) in addition to a common copy. For a family \(U\) form the subspace \(G_U\) with \(z_L=0\) off \(U\) and common component \(y=\sum_{L\in U}\sqrt{S_L}z_L\). On the orthogonal complement \(z_L=-\sqrt{S_L}y\) for \(L\in U\). Its projection compressed to the common copy is \((1+\sum_U S_L)^{-1}\), by the graph Gram matrix.

Take \(V_I=G_{\supseteq I}\ominus G_{\supsetneq I}\). Its projection \(P_I\) compresses to \(Y_I\). These subspaces span the full graph, and comparable distinct indices give orthogonality. For incomparable indices the only shared private coordinates are supersets of the union. Inner products therefore equal \(y^*T_{I\cup J}y'\). Summing their squared moduli on orthonormal bases gives exactly the displayed trace term.

For the addition map from the external sum of the \(V_I\), its Gram matrix differs from the identity by Hilbert–Schmidt norm at most \(r\). Thus \(\sum P_I\) is at least \(1-r\) times the full graph projection. Compress to conclude.

## Limits

The trace test is sufficient and can be wasteful under replication. The proof needs only an operator bound on the off-diagonal Gram matrix. Replacing each \(T_{I\cup J}\) by the identity generally loses shared directions. No averaging of the premise without controlling bad samples.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, worth testing with the log-determinant construction.** Separate directions shared by several boundary patches before estimating their angles. Duplicate one nonorthogonal pair in independent sectors. Its trace cost multiplies by the number of sectors while the Gram operator norm stays unchanged. This kills a naive uniform trace criterion and recommends an operator estimate per block. Open for the actual transfer kernel.
