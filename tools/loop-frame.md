---
name: Resolving planar contractions into weighted graph paths
does: Represent a finite principal graph calculus by loop coefficients with local square-root weights at turns.
use_when: A basis of simple summands is known but insertions, adjoints and multiplicity spaces must all survive gluing.
kind: construction
field: Subfactor planar algebras
status: proved
checked: CHECKED by Codex. Derived the loop and reversal tests and kernel-checked an SU(2) obstruction to taking absolute coefficients.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-penneys-embedding.html — §§2–3, HR 4.4–6, §§5–6, HR 2.19–23 and HR 3.31–38
found: 2026-12-28
---

## Statement

PROVED in outline with CITED frame results. Let $G$ be a finite bipartite multigraph with adjacency multiplicities $a_{vw}$ and a strictly positive vector $\lambda$ satisfying $A\lambda=\delta\lambda$. For colour $(k,\pm)$ take complex functions on based closed walks of length $2k$ starting on the indicated side. For a shaded planar tangle sum over compatible vertex labels of regions and edge labels of strings, retaining the specified output walk. Multiply input functions at their marked walks. Each cup or cap contributes $\sqrt{\lambda_w/\lambda_v}$ with $w$ inside the turn, $v$ outside. Adjoint reverses walks and conjugates. These operations form a planar star algebra of loop value $\delta$.

A subfactor planar algebra with finite principal vertex set embeds as a planar star subalgebra for its principal graph. Use a representative minimal projection $p_v$ of each new simple at depth $n$, its unnormalized closing trace as $\lambda_v$, and one edge to $w$ at depth $n+1$ per basis vector in the corner $(p_v\otimes1)E_{n+1}p_w$, with $E_{n+1}$ the next box algebra. Choose orthonormal edge intertwiners, resolving the identity on each extended projection. Expand boxes along the resulting paths and read a matrix coefficient on a path followed by a reversed path.

## Why it works

CHECKED. Closing a new backtrack at $v$ costs $\sum_w a_{vw}\lambda_w/\lambda_v=\delta$. Reversing an adjacent pair of opposite bends cancels the two ratios. Summing over parallel **edges** implements a resolution of identity including multiplicities. CITED. The full argument verifies insertion and reflection slice by slice. The depth-zero empty projection makes the coefficient map faithful. I did not check the frame construction or root separation theorem.

## Limits

Injection gives no claim of surjectivity or entrywise positivity. Infinite graphs and nonplanar crossing rules need separate arguments.

## Tried on

- Yang–Mills (2026-12-28) · CHECKED, failed for repeated absolute recoupling. In four SU(2) doublets use unnormalized products $a=\epsilon_{12}\epsilon_{34}$ and $b=\epsilon_{13}\epsilon_{24}$ with $\epsilon_{01}=1=-\epsilon_{10}$ and zero diagonal. Set $c=2b-a,\ d=2a-b$. The orthogonal pairs $(a,c),(b,d)$ have squared norms $(4,12)$, and $[b\ d]=[a\ c]B/2$ for $B=\begin{pmatrix}1&3\\1&-1\end{pmatrix}$. Thus two switches cancel exactly, but $|B|^2$ (entrywise modulus then matrix square) has row sums $10,6$. Repeating $n$ pairs on the all-ones vector gives at least $(3/2)^n$ per entry after normalization. See [Lean core](../work/Pairing.lean), declarations grams, signedPairs, majorantPairs. The tensor interpretation and division by $4^n$ are hand steps.

ARGUED, open. Test contraction of a signed block **before** taking a norm on an actual plaquette strip, with all boundary multiplicities. Reject the approach if one must pay a fixed factor above one per recoupling. This example excludes only that positive majorant. It neither models the full transfer nor proves a nonabelian decay estimate.
