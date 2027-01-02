---
name: Localize a fixed permutation by cancelling unchanged pairs
does: Compile sparse parallel changes and irreversible merges on a nearly full grid with one fixed involution.
use_when: Free coordinate permutations act on all rows at once and there is no room for extra control bits.
kind: construction
field: Finite transformation semigroups
status: proved
checked: Codex checked both conjugations, parity isolation, the partially occupied row case and the boundary count. The two batches were tested on all grid points in four small cases. No exhaustive word synthesis.
source: https://arxiv.org/pdf/2612.37473v1 Lemmas 6–9 and Proposition 10, §§4–5, PDF pp. 7–11
found: 2026-12-29
---

## Statement

PROVED · Let \(X=[m]\), \(d\ge2,\ r\ge1\) integers with \(7r+6\le m\). On \(X^d\) intersperse arbitrary products of unary permutations with occurrences of a **single** involution \(P\) moving \(8dr+2\) positions. There is a choice of \(P\) for which either operation below costs at most two occurrences, with everything else restored.

- Perform up to \(r\) disjoint three-cycles on any line parallel to coordinate \(a\).
- In a plane with varying coordinates \(a,b\), \(b\) the cyclic successor of \(a\), swap two given \(a\)-values on any even set of at most \(2r\) rows indexed by \(b\).

PROVED · Put \(c=6d+1,\ a_0=3c+8,\ s_0=(2d-1)a_0,\ \Phi=8\lceil m/(4r)\rceil+2a_0,\ \Psi=2\lceil m/(2r)\rceil+a_0\). One arbitrary grid transposition costs at most \(s_0\), an arbitrary line permutation at most \(\Phi\), and a row selection without parity or size restriction at most \(\Psi\). Allow arbitrary unary maps between uses. For \(2\le n\le(m-1)m^{d-1}+1\) there is one code of \(n\) states on which every transformation costs at most
\[
 2(2d-1)m^{d-1}\Phi +2(m-2)m^{d-2}\Psi+2s_0m^{d-1}
\]
uses of \(P\), hence at most one more unary layer.

## Why it works

CHECKED · Reserve distinct symbols \(o,u,v,w,\alpha_i,\beta_i\ (1\le i\le2r+1),\ \theta_i\ (1\le i\le2r),\ \zeta_i\ (1\le i\le r)\). These names need no vacancies. In every cyclic plane set all other coordinates to \(o\). Put into \(P\) the pairs
\[
 (\alpha_i,u)\leftrightarrow(\beta_i,u)\quad (i\le 2r+1_{a=1}),\qquad
 (v,\theta_i)\leftrightarrow(w,\theta_i)\quad(i\le2r).
\]
The symbol classes distinguish the planes even at \(d=2\). Let \(S\) exchange the first \(k\le r\) names \(\alpha_i\) with \(\zeta_i\) in coordinate \(a\). In \((SPS^{-1})P\) only those pairs change, each giving a three-cycle. Exchanging \(\theta_i,\zeta_i\) in coordinate \(b\) instead modifies just one direction and gives \(2k\) row swaps. Conjugate the whole result to rename symbols and fixed positions.

CHECKED · A pair of disjoint swaps equals \((ij)(kl)=(ijk)(jkl)\) in right-to-left order. Thus an even matching of at most \(2r\) edges costs four. Multiply \(P\) by all its pairs except the extra one using four plus two calls per direction. This isolates a single direction-one swap at cost \(c\). For \(x,y\) on a different line, choose \(z\) differing from \(x\) in coordinate one only. Conjugating \((xz)\) by a line three-cycle sending \(x\) to \(y\) gives \((yz)\). Sandwich \((xz)\) by this swap. A path of at most \(d\) coordinate changes forward and back without repeating the last edge isolates arbitrary endpoints. For a line permutation factor each cycle into two reflections, yielding two matchings. Remove an odd leftover in each and batch the rest. For row selection remove one odd row if needed.

CITED · Arbitrary grid permutations use \(2d-1\) rounds of parallel line permutations. Match source lines to destination lines by edge-coloring their regular bipartite multigraph with \(m\) colors. Move along coordinate one to color, recurse inside each color, then move to destination. Each round costs at most \(m^{d-1}\Phi\).

PROVED · Encode outside slice \(x_1=1\) except for \(p=(1,1,\ldots,1)\), also including \(q=(2,1,\ldots,1)\). For a nonpermutation move one equal-destination pair to \(p,q\) and replace \(1\to2\) in coordinate one. Sort remaining representatives by destination in consecutive lines in slots \(2,\ldots,m\), leaving vacancies last. For each \(j=2,\ldots,m-1\), protect a line if \(j\) is occupied and \(j+1\) is empty or has another destination. Exchange \(j\) with slot 1 on those lines, globally replace \(j\to j+1\), then undo protection. Each selection costs at most \(m^{d-2}\Psi\).

CHECKED · Every run leaves one representative at its right end even in the last partial line. A destination on \(k\) lines crosses \(k-1\) boundaries, each crossed by at most one destination. Thus at most \(m^{d-1}-1\) further pair merges are needed. Move each pair to \(p,q\) in at most two swaps, restoring the empty slice by replacement. Finish with a permutation. Destination labels are used by the compiler only.

## Limits

For fixed \(d\) at the least side satisfying capacity, choose \(r=\min(\lfloor(m-6)/7\rfloor,\lfloor(B-2)/(8d)\rfloor)\) under a support budget \(B\ge2\). If this vanishes use the [single transposition](spare-slice.md). This gives depth \(O_d(\max(n^{1-1/d},n/B))\). CHECKED · [Direct enumeration](../work/2026-12-23/b20/spot-check.py) for \(d=2,3\), \(r=1,2\), \(m=7r+6\) verified both operations on every grid point for each direction and batch size. See output, lines 2–5. The later floating-point test in that log is separate.

The extra odd pair matters for even \(m\), when every coordinatewise permutation is even on the grid.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — A conjugated replica switch could cancel unchanged links. Test the action terms straddling the selected rows first. They still couple the moved and fixed sites, and cancellation of the permutation outside the selected set controls no integral there. No bound obtained.
