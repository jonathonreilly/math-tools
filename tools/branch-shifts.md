---
name: Branch-specific labels for simultaneous shift embeddings
does: Builds a graph of optimal chromatic number for its degeneracy inside two restricted graph classes.
use_when: A tree of possible colourings must embed injectively even where different branches have a common history.
kind: construction
field: Structural graph theory
status: proved
checked: Codex checked why the extra label is injective across branches and why the palette contradiction survives thinning.
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/62.pdf pp. 1–7, Theorem 1 and Lemmas 4–7
found: 2026-12-26
---

## Statement

**PROVED** For integers \(k\ge1,\ r\ge2\) there is a finite \(k\)-degenerate graph of chromatic number \(k+1\), odd girth at least \(2r+1\), contained as a subgraph of both the shift graph on increasing natural \(r\)-tuples and the 0110 class. Shift edges join consecutive length-\(r\) windows of an increasing \((r+1)\)-tuple. The second class starts with one vertex and an earlier pointer point. Allow doubling an ordered structure at a cut, identifying the strict prefix and appending the two suffixes. Also allow doubling at a vertex \(y\), sharing the strict prefix before its pointer and ordering the two remaining intervals (pointer up to \(y\), then \(y\) onward) as first copies 0,1 then second copies 1,0. Add the edge between copies of \(y\). Retain all old edges and pointers within copies and allow subgraphs.

## Why it works

**PROVED** Use \(d=r-1\) and enough phases \(n\) for \(\chi(\operatorname{Sh}_d(n))>2^k\). One may start at \(2^k+1\) and repeatedly increase the size by iterated exponentials, using that a \(q\)-colouring of shift edges gives a \(2^q\)-colouring by outgoing palettes.

Build a finite rooted tree of names, one position per successive depth. At name \(c\) attach a family of fresh continuation trees for the empty list, one child option per subset of \([k]\). For each list \(\pi\) of length below \(k\) and each later-phase name \(z\) anywhere in its family, attach a fresh family for \((\pi,z)\). At the last position options terminate. This is finite by constructing depths backwards and lists forwards. Select ancestor pairs \((b,c)\) of increasing phase with a list \(\pi\) at \(c\). Their arrows go precisely to selected \((c,z)\) for \(z\in\pi\). To embed in 0110 put a marker for \(c\) first, then its families in increasing list length, then the vertices ending at \(c\) pointing to this marker. The last entry of a list already supplies a witness pointing to all earlier entries. Duplicate that witness above the current image by an ordinary cut. For a new marker use the second copy in a vertex doubling, preserving ancestor witnesses in the shared prefix as in Lemma 4.

**PROVED** For the shift labels, phase \(j\) has \(M_j\) rounds. In each put a position for every choice of \(d-1\) earlier phases and one index in \([M_j]\) per chosen phase, or a dummy if impossible. A round occurrence comprises names descended from one entry to that round, up to its end. Label occurrences uniquely in temporal order. Each real name thus receives a \(d\)-tuple of active earlier labels indexed as specified, ending with its occurrence label. Along a branch child choices announce palettes. At phase end thin all active label sets and the current round labels to a product on which the palette for each phase type is constant. Choose sizes backwards from \(B_{n+1}=1\). Take \(M_j\) large enough for the finite product Ramsey theorem in \(j\) coordinates with \((2^k)^{\binom{j-1}{d-1}}\) colours and side \(B_{j+1}\). After constructing the suffix take \(B_j\ge M_j\) at least the largest total number of name/list pairs in one round occurrence. At phase start use the first \(M_j\) of the \(B_j\) reserved labels per earlier phase for the product.

**CHECKED** For each occurrence, separately in each phase preceding the entire \(d\)-tuple, inject all its name/list pairs into that phase's **full** starting reserve. Prepend the assigned label to the tuple of \(c\). The first \(d\) entries identify \(b\) on the common history. Select \((b,c)\) for the list. The last entry distinguishes occurrences, the first distinguishes all choices within one. Arrows shift. Outdegree at most \(k\) and increasing phase give degeneracy. In a putative \(k\)-colouring, follow the option for a longest list of selected successors of distinct colours and announce their palette. Any selected successor inside this option has colour inside the palette or extends the list. For a shift of phase types the selected incoming vertex therefore has colour in the earlier palette and outside the later one by adjacency to the list. Even discarded labels were in the earlier constant box. This properly colours the smaller shift with \(2^k\) palettes, impossible.

## Limits

The sizes grow very fast. Copying a round label without the injection can identify vertices across branches. I did not independently reproduce all 0110 embedding invariants or the separate 37-vertex witness.

## Tried on

- Erdős 62 (2026-12-26) — PROVED for hosts containing the indicated classes, including ballot and single internal run patterns via Lemma 7. Untested for other patterns. First test containment of the needed shift or 0110 class.
- Yang–Mills (2026-12-26) — ARGUED no use. The palette construction is qualitative and finite but grows with the imposed complexity.
