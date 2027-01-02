---
name: Witness rectangles with defect descent
does: Forces quadratically many missing pairs without assuming a maximum defect bound.
use_when: Deleting any edge enables a colouring and dense parts would reserve private colours.
kind: bound
field: Extremal graph theory
status: proved
checked: Codex checked the two-colour matrix and the budget loss per moved vertex.
source: https://github.com/Javilop/erdos-917-critical-graphs/blob/8403069a05d2ada46b0f8c7b2649d2bd79383936/paper.pdf pp. 3–4, Lemma 3
found: 2026-12-26
---

## Statement

**PROVED** Let \(G\) be finite, simple, undirected, \(\chi(G)=6\), and \(\chi(G-e)\le5\) for every edge. Partition the vertices into three ordinary parts of minimum size \(a\) and an exceptional set of size \(s\). For the number \(M\) of unordered missing pairs crossing ordinary parts,
\[
 (a-s-6)_+^2\le21M.
\]

## Why it works

**PROVED** Let \(d\) be the largest number of misses of one ordinary vertex into any one other ordinary part, \(h=d+1\). If \(a>5h\), delete a cross edge and five-colour. A colour used more than \(h\) times in one part is private to that part among ordinary parts. Each part has one, and the deleted edge forces a shared light colour. Two parts \(I,J\) each have just one heavy colour. Their heavy sets \(U,V\) are independent even before deletion, of sizes at least \(a-2h\).

Span over \(\mathbb F_2\) the neighbourhood vectors into \(U\) from \((I\setminus U)\cup S\), obtaining \(X\), and define \(Y\) similarly for \(V\). For each \(xy\in E(U,V)\) recolour after deleting it. On a side with a unique heavy colour its endpoint must see a vertex of that colour or could be recoloured. Its neighbourhood on that side gives a light set \(P\) containing the endpoint, with indicator in the span. With four heavy colours, one such side times the opposite singleton isolates the edge.

**CHECKED** With three, on the two witness sets \(P,T\) label light colours by bits \(p,q\) extended by zero. Then \(1_P\otimes1_T+p\otimes1_T+1_P\otimes q\) tests equality there and is zero elsewhere. Restricted to edges it isolates \(xy\). Thus the sum of row and column spaces surjects onto edges, forcing \(M\ge(|U|-\dim X)(|V|-\dim Y)\ge(a-4h-s)_+^2\).

**CHECKED** Set \(L=a-s-6>0\). If \(21M<L^2\), the two cases imply \(d>4L/21\), since \(L+6\le\max(5h,4h+\sqrt M)\) and \(1/\sqrt{21}<5/21\). Move the worst vertex to \(S\). This removes at least \(d\) misses, while the squared positive part drops by at most \(4L\). Induct on the number of ordinary vertices.

## Limits

Do not delete the vertex from the graph. Criticality must persist. No asymptotic local estimate is needed here. The final density improvement also uses CITED clique results, which I did not verify.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no deletion and recolouring certificate for Wilson links. Moving a bad link to a boundary need not remove enough interaction.
- Erdős 917 (2026-12-26) — PROVED partial bound via the partition selected by an edge in §4. Approaching \(1/4\) needs more than this three-part penalty.
