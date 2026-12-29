---
name: From positive words to commuting filters
does: Force simultaneous orthogonal diagonalization from sign tests on arbitrary products of complementary filters.
use_when: Compressed insertions are closed under adjoints and complements, but pairwise commutation is unknown.
kind: rigidity
field: Ising field theory
status: proved
checked: CHECKED by Codex via an acute cone and by a Haar obstruction
source: https://hexagonmath.org/2612.07009v1 §2, simultaneous diagonalization lemma following the annular filter construction
found: 2026-12-26
---

## Statement

PROVED. Let \(V\) be a finite-dimensional real Hilbert space, \(S\) a spanning set, and \(\mathcal F\) a family of operators closed under \(M\mapsto M^*\) and \(M\mapsto I-M\). Suppose
\[
\langle y,M_k\cdots M_1 x\rangle\ge0
\quad(x,y\in S,\ k\ge0,\ M_i\in\mathcal F).
\]
Then all filters are commuting self-adjoint positive contractions. A connected group acting continuously by orthogonal maps and normalizing this family preserves each joint eigenspace.

## Why it works

CHECKED. Take the closed conical hull of the words on \(S\). Moving a word across an inner product proves acuteness, hence pointedness. It spans by the empty word. A sum of a basis from the cone is strictly positive as a functional on every nonzero cone vector, giving a compact base. Its extreme points span by finite-dimensional convexity. On any extreme ray \(x=Mx+(I-M)x\) forces both terms onto the ray. A basis of such rays diagonalizes the family with real spectrum in \([0,1]\). Adjoint closure makes each operator normal, hence self-adjoint. There are finitely many joint eigenspaces, so connected rotations cannot permute them nontrivially.

PROVED application. Insert large radial gaps between annuli, renormalize the leading energy and project to its eigenspace. Replica overlap positivity survives for whole words. The paper goes on to exploit the resulting vanishing off-diagonal elements in a spin fusion identity.

## Limits

ARGUED. Single insertions do not give word positivity. This argument alone does not show simplicity. The library's overlap-filter.md treats the input. I have not verified the CFT construction, fusion bounds or current estimates.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED. Failed for the unrestricted Wilson word set even before filtering. For independent Haar unit quaternions \(U,V\), the normalized traces of \(UV\) and \(UV^{-1}\) are \(u_0v_0\mp\vec u\cdot\vec v\). Their centered product averages to \((1-3)/16=-1/8\). This falsifies a universal positivity assertion including these words and this coupling. A smaller cone would need both spanning and closure.
