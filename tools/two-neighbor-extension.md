---
name: Adding a point with prescribed integer-distance neighbors
does: Adds a remote point with exactly zero, one or two prescribed neighbors while retaining general position.
use_when: A graph is built by attaching paths and every spurious edge matters.
kind: construction
field: Discrete geometry
status: proved
checked: CHECKED by Codex — conic parameter, two-root bound and exceptional endpoints
source: https://github.com/Javilop/erdos-130-integer-distance-graphs/blob/0141b44f6d344eb4f089bf3215be5785f2b5130f/paper.pdf §6 Lemma 6 pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. Let $H>1$ and $P\subset\mathbb R^2$ be finite, all distances $>H$, with no collinear triple or concyclic quadruple. Given $A\subset P$ of size at most two, one can add a point outside any given bounded region, retaining those conditions, whose distances to old points are integral exactly on $A$.

## Why it works

Zero or one prescription leaves the plane or a large integer-radius circle minus countably many forbidden lines, circles or their intersections. For two put the centers at $0,(L,0)$ and use distances $m,m+1$. Take
$$2Lx=L^2-1-2m,\qquad Y=2Ly=\sqrt{4L^2m^2-(L^2-1-2m)^2}.$$
Large integer $m$ works geometrically since $L>1$. A linear relation $dY=A+Bm$ holding three times forces a polynomial identity by squaring. At zero it gives $A^2+d^2(L^2-1)^2=0$, then $B=0$. This excludes old lines and old circles are bounded. For another point $(c,d)$ an integral distance $m+k$ has $|k|\le\sqrt{c^2+d^2}$. The relation now has $A=L(c^2+d^2-k^2)-c(L^2-1)$ and $B=2(c-kL)$. CHECKED. Vanishing forces $d=0,c=kL,k(k-1)=0$, exactly the two centers.

## Limits

The construction avoids finitely many bad integer parameters. A countably infinite old configuration need not leave any. With three prescribed neighbors this conic argument breaks. No audit of the global infinite-graph classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Integer-distance adjacency has no Wilson transfer analogue.
- Erdős 130 (2026-12-26) · PROVED for the insertion step. Use it repeatedly on fresh paths with two old endpoints.
