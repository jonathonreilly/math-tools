---
name: Transport across distant cut labels by overlapping windows
does: Moves support information across a long chart chain with only a single short enclosure error per comparison.
use_when: Only short consecutive windows of labels are understood and successive coarse enclosures would drift.
kind: multiscale
field: Geometric group theory and Diophantine approximation
status: proved
checked: Codex checked the window margins, conjugate slope identity and the telescoping homomorphisms by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §7.2–7.3, transfer between old windows and nested cuts
found: 2026-12-28
---

## Statement

**PROVED** in the paper’s conditional permutation calculus. **CHECKED** geometric form. Suppose any interval $W$ of $l$ consecutive integer labels gives a circle partition by the corresponding points with mesh $\le C/l$. An object controlled in a union of cells can be declared controlled in a larger such union whenever both descriptions together fit in one window of at most $n$ labels, including a fixed margin of $B$ extra labels at each end. Assume this implication composes and descriptions agree on common subpartitions.

Start with an interval $I$ of length $\le A/n$ described in a window of between $\lfloor n/4\rfloor$ and $\lfloor0.9n\rfloor$ labels. Let $J$ contain its closed $\delta$-neighborhood for fixed $\delta>0$. The endpoints of $J$ have labels in a window of at most $B$ integers at distance at most $Kn+B$ from the source window. For all sufficiently large $n$ at fixed $A,B,C,K,\delta$, control passes from $I$ to $J$ using only the old laws, with intermediate extension at each end at most
\[
 9C(1+\lceil20(K+2)\rceil)/n .
\]
Apply one coordinate at a time for rectangles when coordinate controls intersect.

## Why it works

**CHECKED.** Enclose $I$ by the cells meeting it from a subwindow of length $L=\lfloor n/8\rfloor$. This discards the extreme labels. Move that window by steps of at most $\lfloor L/2\rfloor$ to one covering the target labels and margins, taking at most $\lceil20(K+2)\rceil$ steps for large $n$. Each pair fits inside the old range including margins. Each enclosure costs at most $C/L\le9C/n$ at either end. The last lies inside $J$. For many comparisons start every bridge afresh from **the original** $I$, then compose the exact equalities obtained on it.

**PROVED** application. For $\tau=(1+\sqrt5)/2$, cuts $i\tau\bmod1$ have separation $\ge c/n$ and mesh $\le C/n$ in an $n$-window. Write $\nu(a+b\tau)=b$. Choose $\lambda=\tau^k$ with $\lambda c>1000(C+1)$ and $|\bar\lambda|<1/1000$. A line of slope $\lambda$ separates strips a horizontal distance $d\ge c/\lfloor6n/5\rfloor$ apart at height $\le5C/n$. For $|d|\le2C/n$ and $|\nu(d)|\le6n/5$,
\[
 \nu(\lambda d)=\bar\lambda\nu(d)+\nu(\lambda)d
\]
keeps the transverse label in an old window. Chart comparisons supply commutation of left prefix and later right suffix. If $f=l_i h_i$ with commuting images and $l_i$ commutes with $h_j$ for $i<j$, then $l_i(t)^{-1}l_j(t)$ centralizes the image of $l_i$ because both prefixes induce the same conjugation there. Successive differences are commuting homomorphisms by this factorization. This assembles the enlarged partition.

## Limits

The last paragraph uses the paper’s additional chart and reindexing laws. A mesh estimate by itself proves no commutation. A chain of approximate identities still accumulates its algebraic errors. I did not check the full list of finite relations or the spare-track accounting.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct estimate.** Re-anchoring could control geometric padding across block translations. Test two overlaps for exact agreement on the same gauge-invariant observable. A positive error per translated block still accumulates, and there is no small conjugate label supplied by cubic geometry.
