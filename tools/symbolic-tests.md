---
name: Symbolic tests in complementary Fourier coordinates
does: Certify approximate identity of a unitary circuit by exact checks on pairs of orthogonal binary subspaces.
use_when: Controlled linear operations alternate with adaptive zero tests in the position and Fourier bases.
kind: computation-to-proof
field: Quantum information and finite harmonic analysis
status: proved
checked: Codex checked the quotient model, commuting coarse tests, depth costs and balancing. The full circuit applications were not audited.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000109-quantum-feistel-ideal-cipher/quantum-feistel-ideal-cipher.pdf §8, definitions and Theorem 8.6, pp. 14–19
found: 2026-12-22
---

## Statement

**PROVED** (Theorem 8.6). Use $m\ge1$ words in $G=\mathbb F_2^n,\ N=2^n$, a finite control set $C$, and the Hilbert space with orthonormal basis $(c,x)\in C\times G^m$. A step is one of the following.

* Permute the control and apply $x\mapsto M_c x$ with $M_c\in GL_m(\mathbb F_2)$.
* Partition the control set into blocks. Within each block, a finite binary decision tree tests $a\cdot x=0$, $a\in\mathbb F_2^m$. Each leaf permutes the control within that block, leaving words unchanged.
* Do the same in the Walsh basis, testing $u\cdot\chi=0$ for Fourier labels $\chi$.

A finite group acts on controls and permutes word indices by $P_\sigma$. Fix an invariant nonempty set $C_0\subseteq C$. Start a symbolic run at each $c\in C_0$ and pair of subspaces $E\perp U\subseteq\mathbb F_2^m$. Test membership in $E$ or $U$ respectively. Linear steps take $(E,U)$ to $(M_c^{-T}E,M_cU)$. Keep the product $L$ of the linear steps in execution order. Require that for each run some $\sigma$ takes the initial control to the final one and with $M=P_\sigma^{-1}L$,
$$
 (M-I)E^\perp\subseteq U,\qquad (M^{-T}-I)U^\perp\subseteq E
$$
using the **initial** subspaces.

For each test step take the largest tree depth of any block reached by such a run. Sum square roots of these depths separately over position and Fourier steps and choose upper bounds $e,f\ge1$ for the two sums. On every group-invariant vector $\psi$ supported on controls in $C_0$, the actual circuit $T$ satisfies
$$
 \|T\psi-\psi\|\le23\sqrt{ef}\,N^{-1/4}\|\psi\|.
$$

## Why it works

**CHECKED**. The source expresses the check as isomorphism of formal word lists fixing a known subspace. Realize a pair by words $[e_i]$ in $\mathbb F_2^m/E$ with known subspace $U^\perp/E$. The two inclusions ensure $M^T$ preserves $E$ and acts identically on $U^\perp/E$. Indeed the first gives $(M^T-I)U^\perp\subseteq E$ by duality. This gives the required isomorphism, also when the formal ambient space contains additional known vectors.

**PROVED**. Take a uniform subspace $H\le G$ of size $h$. Replace exact zero tests by membership in $H$ and $H^\perp$ respectively. These commute because the second kind averages translations in $H$. A common basis records a position coset and a character of $H$. Nonzero test values pass by accident with probability at most $h/N$ or $1/h$. Track exact affirmative spans along each history. If a new test conflicts with an earlier conjugate symmetry, skip its affirmative branch. That symmetry makes the tested value uniform. For compatible tests use the random subspace bound. At a fixed depth the branch masses sum to at most one, yielding errors proportional to square roots of depths.

Run this estimate forward and backward. On each compatible history the symbolic inclusions map the affine coset of unresolved labels to a group translate of itself. Exact symmetric amplitudes are constant on that coset. Negative tests exclude at most an $\epsilon^2$ fraction where $\epsilon=e\sqrt{h/N}+f/\sqrt h$. For $\epsilon\le1/4$ the forward and reverse retained portions overlap on at least $7/8$, so their amplitudes can be compared. The source bounds total error by $11\epsilon$, testing the last replacement against a fixed output vector independent of $H$. Round $h=\sqrt N f/e$ to a nearest power of two in log scale. Outside the nontrivial range use the unitary bound two.

## Limits

One needs every symbolic input, including degenerate subspaces. A match of the final spans alone need not fix known coordinates. This concerns a particular gate set and Boolean Fourier duality. No kernel verification of the theorem is claimed here.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct application. The center of SU(2) gives a two-element alphabet per independent sign. Grouping many signs into a large word would require all gates to respect the same binary linear actions on those words. A single noncentral character tests the failure of that reduction.
