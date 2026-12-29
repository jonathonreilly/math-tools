---
name: Joint prefix counts by splitting off the all-positive chain
does: Turns a recursion with two traversal orders into symmetric generating functions for the counts before the first minus.
use_when: A traversal reaches the second subtree only if the first has no stopping mark.
kind: counting
field: Enumerative combinatorics
status: proved
checked: Codex re-eliminated the common-start system, factored it positively and kernel-checked a failed refinement at size three.
source: https://hexagonmath.org/pdf/2612.07566v1 pp. 1–5, Theorems 1–2 and §3
found: 2026-12-28
---

## Statement

PROVED. Take all finite ordered binary trees, including the empty tree, with a sign at every vertex. A right child must have opposite sign to its parent. Let \(I,R,P,Q\) count the initial pluses in the recursive orders left-root-right, right-root-left, left-right-root and right-left-root respectively. Stop at the first minus or at the end. Give a tree with \(n\) vertices and \(k\) minuses weight \(z^nt^k\). Write \(J_{U,V}=\sum_T z^nt^k x^{U(T)}y^{V(T)}\).

Let \(S=\sum_T z^nt^k\), so \(S(1-tz^2 S^2)=(1+zS)(1+tzS)\) with constant term 1. Set
\[
 A=(1-xyz)^{-1},\quad d=1-z-S^{-1},\quad
 E(x)=(1-xz-d)^{-1},\quad B=(1-xz)(1-yz),
 \qquad \kappa=d-\frac{z(1-z)(t-d)S}{1+tzS}.
\]
Then
\[
 J_{R,Q}=A(1+d E(x)E(y)/S),\qquad
 J_{I,Q}=\frac{(1-z)BA+tz\kappa E(x)E(y)}{(1-z)B-tz},
\]
and **only after setting \(t=1\)** the third identity is
\[
 J_{R,P}=\frac{BA+z^2 S E(x)E(y)}{B-z}.
\]
Thus one can swap the two counts at fixed \(n,k\) in the first two cases and at fixed \(n\) in the third. All inversions are in formal series in \(z\).

## Why it works

PROVED. A subtree free of minus signs is a left chain, one per size. Give it its own state with series \(A\). All other subtrees stop a scan. If both scans start on the right, put \(G=J_{R,Q}\) and let \(M\) be its minus-root part. Put \(Y=G(1,y)\), suppressing \(z,t\). A plus root with empty right subtree increments \(R\) and increments \(Q\) only on a chain. A minus root passes the second scan on to the left only after a right chain. The two equations reduce to
\[
 (1-xz)(G-A)=(1+zS)M,\qquad
 (1+tzS)M=tz(AY+S(G-A)).
\]
CHECKED by hand. Set \(D(x)=1-tz^2S^2-xz(1+tzS)\). Elimination gives \(D(x)(G-A)=tz(1+zS)AY\). At \(x=1\), \(D(1)=(1+tzS)/S\), hence \(Y=E(y)\). This gives a subtraction-free expansion of the excess over chains,
\[
 G-A=tzA(1+zS)(1+tzS)\,D(x)^{-1}D(y)^{-1}.
\]
Expand the last two factors geometrically. The two marks now sit in identical factors.

PROVED. For opposite starts let \(a=(1-xz)^{-1}, b=(1-yz)^{-1}\), \(X=E(x), Y=E(y)\). CITED in §2 from Fu–Lin–Wang are the single-order marginals, including \(P\) at \(t=1\). For \(F=J_{I,Q}\), let \(F_-,Y_-\) restrict to minus roots. Separating the first chain gives
\[
 (1-z)(F-A)=aF_-+z(X-a)Y_-,\quad
 F_-=tz[bF+X(Y-b-Y_-)],\quad
 Y_-=\frac{tz(1-z)S bY}{1+tzS}.
\]
Use \(X-a=daX,\ Y-b=dbY\) and eliminate. For \(H=J_{R,P}\) at \(t=1\), adding the root cases gives \(H-A=xz(H-A)+zbH+z(Y-b)X\). Here \(d=zS\).

## Limits

CHECKED. At \(n=3,k=1\), the counts for \((R,P)=(0,1),(1,0)\) are 2 and 1. Summing over \(k\) gives 4 and 4. See `work/Trees.lean` for the kernel calculation over the three possible subtree size splits. I did not replay the paper's general Lean development or derive a tree involution. The record is v1 even though the typeset manuscript says version 2.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no direct use.** In an expansion indexed by rooted trees, first check whether a subtree with no obstruction really has a unique continuation state. Two subtrees of equal size carrying different boundary representations already defeat the single chain state. I see no such reduction for Wilson weights and no specific further open problem where it is justified.
