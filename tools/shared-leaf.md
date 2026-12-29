---
name: Opposite implications on two trees with shared leaves
does: Separate the cost of hitting existing witnesses from the cost of editing away every witness.
use_when: The forbidden pattern encodes two implications and changing a witness can reverse which implication fails.
kind: counterexample
field: Ordered combinatorics and testing
status: proved
checked: Codex checked all four order cases and replaced the random avoidance argument by a deterministic packing.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-removal-fails-for-ordered-binary-matrices-September-25-2026/paper.pdf (§§2–5, construction, confinement, distance and sampling) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-removal-fails-for-ordered-binary-matrices-September-25-2026/build/sections/04-distance.tex#L1-L135
found: 2026-12-28
---

## Statement

PROVED. Use the \(66\times66\) pattern \(H\) and prefix construction of [mode-anchor](mode-anchor.md), with ordered induced copies. For every integer \(h\ge1\), put \(m=2^h,\ d=386h+2,\ n=dm\). There is a binary \(n\times n\) matrix with at most \(m n^{130}\) copies, all using one of \(m\) specified cells at pattern entry \((65,65)\), yet every copy-free edit changes at least \(m^2\) cells. Thus at distance \(\epsilon=d^{-2}\), density measured against \(n^{132}\) is at most \(\epsilon 2^{-h}\), smaller than any fixed positive power of \(\epsilon\) for sufficiently large \(h\).

**Construction.** At depth \(i=0,\dots,h\) index nodes by \(p=0,\dots,2^i-1\), parent \(\pi(p)=\lfloor p/2\rfloor\). Give each node a row block \(R_i^\sigma(p)\) and column block \(C_i^\sigma(p)\) of size \(m/2^i\) for each sign. The signs coincide exactly at the singleton leaves. Place rows recursively in the order minus, left subtree, right subtree, plus, and columns with signs reversed. Add a dummy row group \(R_*\) last and dummy column group \(C_*\) first among nonanchors, both of size \(m\).

Suppress \(p\) for unions over a level. A second subscript \(b=0,1\) restricts to that parity of node index. For each \(1\le i\le h\) prepend the following six modes using 64 groups of size \(m\) per mode per axis, in the same mode order on both axes.

| Mode | First row | Second row | First column | Second column |
|---|---|---|---|---|
| \(V_i^+\) | \(R_i^+\) | \(R_{i-1}^+\) | \(C_*\) | \(C_{i-1}^+\) |
| \(V_i^-\) | \(R_{i-1}^-\) | \(R_i^-\) | \(C_*\) | \(C_{i-1}^-\) |
| \(W_{i,b}^+\) | \(R_{i,b}^+\) | \(R_*\) | \(C_{i-1}^+\) | \(C_{i,b}^+\) |
| \(W_{i,b}^-\) | \(R_{i,b}^-\) | \(R_*\) | \(C_{i,b}^-\) | \(C_{i-1}^-\) |

Between nonanchors put one at dummy incidences. A variable row \(i,p\) against a same-sign column of index \(q\) uses \(p\le q\) at depth \(i\) and \(\pi(p)\le q\) at depth \(i-1\), replacing both comparisons by strict ones for minus, except shared leaf against shared leaf always uses \(\le\). Put zero elsewhere. There are \(384h+2h+2\) groups of size \(m\) per axis counting whole signed levels and shared leaves. Each variable position meets at most four modes. Rows are unions of at most three suffixes of signed column levels, counting the leaves once. Thus the prefix lemma applies.

## Why it works

PROVED, CHECKED. A copy needs corner \(\left(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\right)\). Write \(p,q\) for child row and column indices and \(a,c\) for parent row and column indices. In \(V^+\) the order and lower right give \(\pi(p)\le a\le c\), forcing upper right one. In \(V^-\) they give \(\pi(p)\ge a\ge c\) using upper right instead, forcing lower right zero. In \(W^+\), \(\pi(p)\le c\le\pi(q)\) and common parity force \(p\le q\), again impossible. In \(W^-\), \(\pi(p)\ge c\ge\pi(q)\) forces \(p\ge q\). Upper left one now requires a shared leaf with \(p=q\). Fixing that cell leaves at most \(n^{130}\) choices. Flipping just those diagonal cells makes \(W^+\) copies with the actual parent column.

PROVED. Call cells protected if incident to an anchor or dummy, or if both endpoints are root positions. One intact choice of representatives of all groups along a common path suffices **on protected cells alone**. If the edited matrix avoids \(H\), every sampled mode avoids the corner because its signatures survived. The left column of ones in a \(V\) test forces lower right \(\le\) upper right. The lower row of ones in a \(W\) test forces upper left \(\le\) upper right. Along the chosen path the unchanged plus root one therefore propagates via \(V^+\) then \(W^+\) to a one at each next diagonal. The minus root zero propagates via \(V^-\) then \(W^-\) to a zero. These conflict at the same leaf cell.

CHECKED alternative to random path selection. Label every size-\(m\) class by residues modulo \(m\), consecutively by node within a level. For each pair \((u,v)\) take label \(u\) on all anchor, dummy and root row classes, label \(v\) on the corresponding column classes, and label \(z=u+v\bmod m\) on **both** axes at every deeper level. Those labels select one path to \(z\). Each protected cell identifies \((u,v)\) uniquely from \((u,v),(u,z)\) or \((z,v)\). The \(m^2\) protected sets are disjoint, so fewer edits leave one intact. No independence is required.

## Limits

The deeper variable pairs can coincide across choices. Charging them as disjoint would invalidate the proof. The sampling bound \(q^2\epsilon 2^{-h}\) uses independent uniform \(q\)-subsets of the two axes and rejection only on finding a copy. It follows by summing the \(m\) chances \((q/n)^2\). It says nothing about arbitrary adaptive testers. [Lean](../work/Checks.lean) checks uniqueness for the three types of protected labels, the parity comparison and the incompatible chains. The ordered construction and counting argument are by hand.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, caution only. Before modifying a law to remove rare violations, test if a local change can create another forbidden configuration of a different type. This matrix defeats charging only original violations. It supplies no Wilson estimate.
- Ordered removal classification (2026-12-28) — ARGUED, open direction. Search for smaller prefixes that still distinguish opposite implications. Stop if opposite roles can use different leaf cells.
