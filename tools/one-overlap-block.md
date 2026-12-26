---
name: A unitary block bound retaining one overlap
does: Test positivity in arbitrary finite dimension with a four-dimensional matrix and one scalar tail test.
use_when: The weakest directions in two diagonal blocks cannot both saturate a unitary cross term.
kind: bound
field: Operator inequalities and quantum information
status: proved
checked: Codex by hand, two-plane reduction, determinant and endpoint cases
source: https://arxiv.org/pdf/2612.40716v1, §9.2, Lemmas 17–20 and eqs. (30)–(34), pp. 21–22
found: 2026-12-26
---

## Statement

PROVED in Lemma 19's setting. CHECKED general form. Let U be unitary from one complex d-space to another, d≥2. For unit vectors e on the left and f on the right let E,F be their orthogonal projections. Suppose Hermitian A≥PE+M(I−E), B≥QF+N(I−F), with real P,Q, positive M,N. Write c=|⟨e,Uf⟩|, s=√(1−c²), t≥0 and R with rows (c,s),(−s,c). If MN≥t² and
$$\Theta=\begin{pmatrix}\mathrm{diag}(P,M)&-tR\\-tR^*&\mathrm{diag}(Q,N)\end{pmatrix}\succeq0,$$
then the block matrix with diagonal A,B and off-diagonal −tU and its adjoint is positive semidefinite. Its four-dimensional test has determinant
$$(PQ-t^2)(MN-t^2)+t^2(1-c^2)(N-Q)(M-P).$$

## Why it works

CHECKED. Lower the two diagonals first. Make the distinguished entry real by a phase. Complementary basis changes line up the two residual vectors of norm s. Orthogonality fixes the second row and column when s>0. When s=0 choose another matched pair. The remaining unitary can be changed to identity without altering the lowered diagonals. This gives Θ and d−2 copies of the two-dimensional tail with diagonal M,N and off-diagonal −t. Schur elimination gives the determinant above. In particular c=0 requires just PN,MQ≥t² for the two pairs with positive diagonals. At c=1 the cheap pair must itself pass.

## Limits

A determinant alone need not certify positivity. Lemma 20 uses a continuous nonsingular path from positive data. In the Bell application U is a reflection because the third measurement is projective. Choosing parameters anew for each vector would invalidate a common operator certificate. I did not verify the accompanying numerical partitions.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open. Use cheap subspaces on successive vacuum-orthogonal blocks and bound the largest overlap after transport. A single common cheap vector kills the gain. For a trace, even many orthogonal copies of a favorable block defeat a dimension-free conclusion. CHECKED. Set P=Q=1, M=N=4, $t^2=2$. The determinant becomes $4-18c^2$. After eliminating the first diagonal block the second Schur diagonal entry is at least 2. Thus the exact test is $c^2\le 2/9$. The unrestricted norm bound would require $2\le1$. [Lean](../work/2026-12-25/b10/Checks.lean) checks the determinant simplification.
- Minimum dimension for I3322 violation above 1/4 (2026-12-26). ARGUED. Try two cheap planes for the next dimension and test whether their largest principal overlap is forced to one.
