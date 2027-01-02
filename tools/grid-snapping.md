---
name: Sampling a common translate of the lattice
does: Reduce continuous tiling of a thickened finite pixel set to at most 256 discrete orientation choices.
use_when: Translations are free, orientations are restricted and the pieces may be disconnected.
kind: local-to-global
field: Tiling theory
status: proved
checked: Codex derived a shorter sampling proof after alignment and checked the period argument by an independent finite-state description. Authors’ Lean not replayed.
source: https://arxiv.org/pdf/2612.35666v1 §3.4 and https://slef.github.io/one-tile-paper/slop.pdf §8.4 Lemmas 18–19 pp. 33–34
found: 2026-12-26
---

## Statement

PROVED. For a fixed $S\subset O(2)$ allow every translation with each linear part in $S$. Let $D_4$ be the eight signed permutation matrices and $R_\theta$ the plane rotation. For finite nonempty $F\subset\mathbb Z^2$, thicken each point by a centered closed unit square. Existence of an a.e. plane tiling is equivalent to existence of a lattice tiling by translates of $HF$ in the following sense. Choose one set
$$H=R_{-\theta}(S\cap R_\theta D_4),\quad 0\le\theta<\pi/2,$$
then use arbitrary translates of $RF$ with $R\in H$. There are at most $2^8$ different $H$. Independently, for a lattice tiling by translates of finitely many finite shapes, a nonzero period implies the existence of a doubly periodic tiling using those shapes.

## Why it works

PROVED. Split the plane tiling into unit squares. Only finitely many meet a compact set by area and bounded diameter, so a.e. coverage extends to coverage. Away from vertices, adjacent edges are collinear. Paths avoiding the locally finite vertex set connect the interiors, giving a single orientation modulo quarter-turns. Rotate this away. The source then uses strip offsets.

CHECKED alternative. Take one $x\in[0,1)^2$ such that every $x+z$ for $z\in\mathbb Z^2$ avoids every square boundary. Countably many null sets are excluded. Each axis-aligned unit square contains exactly one sample. Within any placed copy $t+RF$, all center differences are integral. Therefore its sample indices are exactly $k(t)+RF$, where $k(t)$ is obtained by rounding $t-x$ coordinatewise. This is a partition of the lattice, retaining even disconnected groupings. Conversely thicken and rotate back. This sampling step works in any dimension once aligned.

CITED cylinder argument, CHECKED as follows. Write a period $u=g u_0$ with $u_0$ primitive and extend $u_0$ to a unimodular basis. On the circumference-$g$ cylinder record at each height all tile starts modulo $g$, anchored at minimum height with a fixed tie rule. There are finitely many symbols. If the maximum vertical span is $h$, whether a row is covered exactly once depends on just $h+1$ consecutive symbols, counting projected sites with multiplicity. Two equal length-$(h+1)$ windows allow periodic repetition between them. Lifting gives a second independent period.

## Limits

ARGUED. For a fixed family of allowed subsets, compactness enumerates non-tilability by finite failures. No uniform algorithm to decide which subsets arise from an arbitrary description of $S$ follows. The sampling proof alone need not preserve a real period. Coupled restrictions on translations invalidate rounding.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A common offset preserves disjoint unit cells. A smooth action integrated over overlapping neighborhoods has no such counting identity. Test exactness already on one plaquette.
- Periodic tiling questions for connected polyominoes (2026-12-26). ARGUED, untested. This removes continuous offsets for existence. The cylinder argument needs one genuine integer period.
