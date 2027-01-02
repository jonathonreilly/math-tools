---
name: Reaching a lowest weight with coherent spin records
does: Map arbitrary bounded-spin inputs to a common lowest-weight subspace with constant success probability in either coupling basis.
use_when: A basis change is easy on extremal weights and difficult on generic magnetic labels.
kind: construction
field: Quantum representation algorithms
status: proved
checked: Codex checked the shell count, sequential projection loss, Euler average and constants.
source: https://arxiv.org/pdf/2612.37284 §2.1, Lemma 2.2 and Appendix B.3, PDF pp. 71–73
found: 2026-12-29
---

## Statement

PROVED. On a sum of SU(2) sectors with $d=2j\le D$ and arbitrary multiplicities, implement the following isometry with distinct retained records.
1. Choose $x,y,z$ with probabilities $1/4,1/4,1/2$ and record $X=2J_i$ sharply. Set $w=8\cdot 2^{\lceil\log_4\max(1,|X|)\rceil}$.
2. Rotate by a $z,y,z$ Euler rotation with three independent angles uniform on the $Q$-point circle grid, $Q$ a power of two exceeding $D$.
3. In order $x,y,z$ add $2J_i$ to a fresh uniform pointer on integers $-w,\ldots,w-1$. Write $y$ for the three outputs. Rotate its direction to $-z$ (identity at zero).
4. Project in each spin sector onto $m=-j$, retaining records.

For every unit vector the squared success norm is at least $1/15360$. In two bases related by a spin intertwiner the isometries before projection intertwine it as well, with the identity on records. Use identical lifts of rotations in both bases.

## Why it works

CHECKED. $\mathbb EX^2\ge d(d+2)/4$ and $|X|\le d$ give probability at least $1/5$ for $4\sqrt d\le w\le16\sqrt d$ when $d>0$. For such a width take the trace of the success effect before the random Euler rotation. Each integer $y$ with $||y|-d|\le w/4$ contributes $(2w)^{-3}$ times the squared norm of the three window projections in reverse order on the aligned coherent vector. Each loses at most $q=2e^{-9/2}$ on the original vector by Hoeffding on $d$ spins. The $i$th loss in sequence is at most $i^2q$ by telescoping. The surviving norm squared exceeds $2/3$. Unit cubes cover the shell of half-width $w/4-\sqrt3/2\ge w/8$, giving at least $\pi d^2 w$ points. Trace is thus at least $\pi d^2/(12w^2)$.

The Euler grid integrates conjugations exactly within each spin by the frequency cutoff. Folding the middle angle gives density $1/\pi\ge(2/\pi)\sin(\theta)/2$. Haar averaging makes the lower bound scalar, at least $d^2/[6w^2(d+1)]\ge1/3072$. Multiply by the good-width probability. Spin zero succeeds surely.

## Limits

The records carry information. Tracing them out or keeping just the success bit need not preserve purity. I did not audit circuit precision, amplification or gate synthesis.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Failed as a direct purity witness. For spin zero with two multiplicity states every input succeeds, including the equal mixture of purity $1/2$. CHECKED. For a maximally mixed spin $1/2$, $w=8$ always. The two shifted pointer intervals share 14 of 16 values. Restricting all three outputs to those intersections leaves scalar window operators. Averaging the first sharp record leaves the maximally mixed state, so these outputs alone contribute $(14/16)^3/2=343/1024$ to success. On any spin the effect acts identically on two multiplicity copies. A pure vector and its equal mixture across those copies have identical record laws. One must estimate the residual multiplicity operator.
