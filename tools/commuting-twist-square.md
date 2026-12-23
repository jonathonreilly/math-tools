---
name: Trace square from commuting conjugate symmetries
does: Bounds the trace of the square of a positive operator by a mean square of twisted traces.
use_when: A symmetry has a disjoint conjugate and the cost of a twist is governed by its cycles.
kind: decay-and-gaps
field: Representation theory and mixing
status: proved
checked: Reader rederived the character inequality by restricting to two commuting actions and checked the cycle count. The diameter bound was not replayed.
source: Half-permutation lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000196-symmetric-group-diameter/tex/idea.tex#L63-L88 | Twisted trace square and cycle bound https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000196-symmetric-group-diameter/tex/trace.tex#L5-L64
found: 2026-12-22
---

## Statement

PROVED · Let \(Y\ge0\) on a finite-dimensional unitary representation of \(S_\ell\), commuting with the action \(g\mapsto R_g\). For the subgroup \(H=S_h\) on the first \(h\) letters, \(2h\le\ell\),
\[
\operatorname{Tr}(Y^2)\le |H|^{-1}\sum_{g\in H}|\operatorname{Tr}(Y R_g)|^2 .
\]
CHECKED · It suffices for the conjugate of \(H\) by some symmetry commuting with \(Y\) to commute elementwise with \(H\). This version works for any finite \(H\) and positive trace-class \(Y\). The absolute square allows complex characters.

## Why it works

PROVED · On an eigenspace of positive eigenvalue, let distinct irreducible \(H\)-types have dimensions \(d_i\) and multiplicities \(m_i\). The span of the copy's operators has dimension \(\sum d_i^2\) by conjugacy and lies inside the original commutant of dimension \(\sum m_i^2\). Thus \(\dim V=\sum d_i m_i\le\sum m_i^2=\mathbb E_H|\chi_V|^2\). Cross terms between eigenspaces in the average are nonnegative by character orthogonality and positivity. Pass to the trace-class limit by finite spectral truncation.

CHECKED · Another derivation decomposes under \(H\times H\) with multiplicities \(n_{ij}\). For the first restriction, \(\sum_i(\sum_j n_{ij}d_j)^2\ge\sum_{ij}n_{ij}d_j^2\), and the analogous inequality holds for the second. The two left sides agree by conjugacy. Average and use \(2d_i d_j\le d_i^2+d_j^2\).

PROVED · For a probability \(\nu\) on \(S_n\) positive semidefinite in every unitary representation, take \(Y\) its average action on ordered distinct \(\ell=t+j\le n\) tuples, \(R_g\) permuting positions. Write \(T_k\) for the average trace on \(k\)-tuples. If \(1\le j\le h\le\ell/2\), a permutation with \(c\) cycles on the first \(h\) positions has its \(\lceil cj/h\rceil\) longest cycles covering at least \(j\) positions. One entry fixes the others in each such cycle of a twisted fixed tuple. The remaining trace is at most \(T_t(\nu)\). Indeed \(|\operatorname{Tr}(A R)|\le\operatorname{Tr}(A)\) for positive \(A\) and unitary \(R\), and ignoring the extra positions embeds functions on shorter tuples in the longer representation. Consequently
\[
T_\ell(\nu*\nu)\le n^2 T_t(\nu)^2
\prod_{i=1}^h(1+(n^{2j/h}-1)/i).
\]
The product is the cycle-count generating function obtained by inserting one letter at a time.

## Limits

CHECKED · An isolated nonabelian irreducible of dimension \(d>1\) with \(Y=I\) gives 1 on averaging over the entire group versus \(d\) on the left. Positivity also matters. Two identical representations with opposite scalar weights cancel in every twist.

## Tried on

- Yang–Mills (2026-12-22) · CHECKED conditional reduction, open estimate. Subtract the invariant sector first and bound the rest by the second moment of the twisted partition functions. The pressure calculation uses a separate purity test for the invariant sector. A slow invariant state kills a twists-only argument immediately.
- Babai’s diameter conjecture (2026-12-22) · ARGUED, the next test proposed in the note is lowering the number of tuple coordinates for which initial mixing must already hold.
