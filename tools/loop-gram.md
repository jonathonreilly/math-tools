---
name: Detecting independent diagrams by the top loop degree
does: Certify generic nondegeneracy of a closure pairing and expose the difference between independence and stable inversion.
use_when: Basis candidates are matchings and each closed component contributes a colour weight.
kind: algebraic
field: Subfactor planar algebras
status: proved
checked: Codex derived the cycle proof and the exponential obstruction at loop value two. The tower and enumeration results were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bisch-jones-fuss-catalan.html §§2–4, BM 3.4 and BM 1.22
found: 2026-12-28
---

## Statement

**PROVED** in BM 3.4 for two-colour Fuss–Catalan diagrams. **CHECKED** general form. For each colour \(i\) fix \(2n_i\) labelled points. Take \(m\ge1\) distinct perfect matchings of the total set, pairing only within a colour. Superimpose \(x,y\) retaining double edges. Let \(g_i(x,y)\) count the resulting cycles in colour \(i\), and set
\[
G_{xy}=\prod_i X_i^{g_i(x,y)}.
\]
The unique term of highest total degree in \(\det G\) is \(\prod_i X_i^{m n_i}\) with coefficient one. In particular the closure pairing has zero radical off its determinant locus.

**CITED** count in §4. On a rectangle with \(2n\) points on each of the top and bottom edges coloured \(0,1,1,0,\ldots\) from the left on both, restrict to noncrossing matchings. Here \(n_0=n_1=n\) and \(m=\binom{3n}{n}/(2n+1)\).

## Why it works

**CHECKED.** A cycle with \(2a\) edges costs \(a-1\) relative to the maximum loop count. Full degree therefore forces every cycle to be a double edge and recovers the original matching. Any nonidentity permutation loses at least two degrees. Equivalently \(2^{g_i}\) counts binary labelings constant along both matchings, the overlap method of BM 1.22.

## Limits

**CHECKED.** At positive integral loop values the matrix is a Gram matrix of equality constraints on endpoint labels. At weights one it is all ones. Even at weights two there is no size-independent lower bound for the least eigenvalue after normalizing the diagonal. Juxtapose \(k\) rectangles of two blocks each. Independently use vertical strands or join the middle two equal colours by a cap and a cup. These \(2^k\) diagrams have normalized principal matrix
\[
\begin{pmatrix}1&1/2\\1/2&1\end{pmatrix}^{\otimes k}.
\]
Each switch merges one cycle, and the alternating tensor has eigenvalue \(2^{-k}\).

## Tried on

- **CHECKED — Yang–Mills (2026-12-28), failed for uniform inversion of this diagram Gram matrix.** SU(2) fundamental lines have dimension two. The disjoint switches already force exponential loss in the equality-constraint pairing. This does not rule out an orthogonal recoupling basis or address the Wilson measure itself.
