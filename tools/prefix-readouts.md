---
name: Subcubic encoding of shared coordinates
does: Test equality of two projected bit strings by a prescribed colored walk in a connected graph of maximum degree three.
use_when: High-degree equality relations must keep independent block translations possible.
kind: construction
field: Graph theory
status: proved
checked: Codex checked degrees, the equal-prefix route and lifting under translation.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Variable-dimension-Weisfeiler-Leman-equivalence-on-general-and-subcubic-graphs-September-25-2026/paper.pdf §7, channels, readout walk and colored block translations
found: 2026-12-26
---

## Statement

PROVED. Take a nonempty finite ordered family of blocks $B$, each with nonempty legal strings $Z_B\subseteq\{0,1\}^{a_B}$. Any pair may share finitely many named projections onto ordered coordinate subsets of equal length on the two sides, each surjecting onto its bit cube. There is a connected vertex-colored graph of maximum degree three with a designated vertex per legal string per block. For each shared projection a fixed sequence of colors specifies a walk between designated vertices iff their projections agree. For two versions of the data, blockwise XOR translations taking legal sets bijectively to their counterparts and agreeing on shared coordinates induce a color-preserving isomorphism.

## Why it works

PROVED. Give each block one initial channel and one per comparison. Run a separate path per string through these channels. In each channel order the bits with the compared $q$ bits first ($q=0$ initially). Form the forest of extendible prefixes of lengths $q$ through $a_B$. Attach full-length leaves to the corresponding path vertices. Match roots to equal roots across a comparison. Attach each initial root to its block anchor and join anchors in order. Color by block and role, distinguishing channels and prefix levels. Follow the path from channel zero, ascend, cross, descend and return along the opposite path. These colors force the comparison. XOR acts at every prefix by its own truncation.

## Limits

CHECKED. Each branching vertex has at most two children and one other neighbor. A root that is a leaf needs only two edges. The price per channel is at most $(a_B-q+2)|Z_B|$ vertices. This statement retains colors. The paper separately removes them by triangles and pendant paths. I did not verify that game's recognition proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for Wilson pressure. The construction preserves designated comparisons, with no control of a statistical weight on added vertices.
