---
name: Recombining labels determined by later coordinates
does: Removes a multiplicity factor when each fibre label can also be read from strictly later variables.
use_when: Cauchy–Schwarz works after stratifying but the number of strata is prohibitive.
kind: bound
field: Weighted incidence estimates
status: proved
checked: CHECKED by Codex — checked the induction and a parity counterexample to dropping the order.
source: https://hexagonmath.org/2612.09620v1 §8, recombining labels
found: 2026-12-28
---

## Statement

PROVED. Let $X_1,\ldots,X_n$ be independent finite variables, $R_i=f_i(X_i)$. On an event $E$ assume $R_i=h_i(X_{i+1},\ldots,X_n)$ for every $i$ in a single fixed order. Then $\sum_r\sqrt{\Pr(E,R=r)}\le1$. For any target map $T$ on the product, if at most $K$ points in $E$ have each fixed pair $(T,R)$, then for complex weights
$$\left\|\sum_{x\in E:T(x)=t}\prod_i v_i(x_i)\right\|_{\ell^2(t)}
 \le\sqrt K\prod_i\|v_i\|_2.$$

## Why it works

Enlarge the event to the specified equalities for the probability proof. For fixed later labels let $A$ impose their values and equalities. CHECKED. Summing over $r_1$ costs at most $\sqrt{\Pr(A)}$ by Cauchy–Schwarz on $\sqrt{\Pr(f_1=r_1)\Pr(A,h_1=r_1)}$. Remove variables in order. For the norm bound take independent probabilities proportional to $|v_i|^2$, use Cauchy–Schwarz on each original labelled fibre, then the triangle inequality over labels. Zero norms are trivial.

## Limits

Independence must hold before conditioning. CHECKED. With three fair independent bits take $E$ to be even parity. Each bit can be read from the other two on $E$, but the reports of all three bits give sum $4/\sqrt8=\sqrt2$. The order is essential. No height assumption enters this lemma.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open for Wilson slabs. Keep one spin variable on each closed cycle until contracting its channel matrices. Test the first pair of cycles sharing a face for a residual fibre multiplicity or a cost growing with the spin cutoff.

CHECKED. For a plaquette or winding cycle of $m\ge2$ edges with only trivial external labels, a bivalent intertwiner is nonzero just for equal spins (CITED Schur's lemma). Thus on independent labels $0,\dots,N-1$ the admissible tuples are diagonal. For $N\ge2$ the final edge cannot report its own label from later coordinates. Make that report constant and read all earlier labels from the final edge. With even a constant target the fibre has size one. Directly, $\sum_k\prod_i|v_i(k)|\le\prod_i\|v_i\|_2$ by Cauchy–Schwarz on two factors and supremum bounds on the others. There is no factor $N$. The same test passes for U(1).

CHECKED. The norm bound also applies if each summand is a cyclic trace of matrices $A_i(x_i)$ interleaved with arbitrary compatible contractions depending on the whole tuple. Use $v_i(x_i)=\|A_i(x_i)\|_{\rm HS}$ at two distinct positions and operator norms elsewhere. Cut the trace at those positions and apply Hilbert–Schmidt Cauchy–Schwarz to the two products before summing labels. This costs no explicit channel count, but the two Hilbert–Schmidt norms may still grow. For identity matrices of size $q$ the product costs $q$, exactly the trace.

CHECKED. Consider four fundamental SU(2) legs. The tensors $u=\epsilon_{12}\epsilon_{34}/2$ and $v=\epsilon_{13}\epsilon_{24}/2$ use the antisymmetric tensor with entries $\epsilon_{01}=1,\epsilon_{10}=-1$ in the indicated slots. Both are invariant by the determinant identity. They are unit vectors with overlap $1/2$. Complete $u$ by normalizing $v-u/2$ and $v$ by normalizing $u-v/2$. The two bases of their plane differ by
$$F=\tfrac12\begin{pmatrix}1&\sqrt3\\\sqrt3&-1\end{pmatrix}.$$
Four alternating changes give $\operatorname{tr}F^4=2$ while replacing each entry by its magnitude gives $\operatorname{tr}(|F|^4)=7/2$. The latter cost grows exponentially on repetition since the top eigenvalue is $(1+\sqrt3)/2$. The one-dimensional abelian case misses this loss. Lean in work/Loop.lean checks the last-label contradiction, tensor Gram entries and the fourth powers after conjugating $2F$ by $\operatorname{diag}(1,\sqrt3)$ to get integer entries. These are tests of the contraction order. A factorization and uniform estimates for actual slab weights are still needed.
