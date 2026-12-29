---
name: Charging duplicated lives to the smaller boundary
does: Give an explicit stabilization threshold even when both children retain nearly all of the parent's live vertices.
use_when: A separating cut can duplicate an unbounded number of labels but partitions their boundary occurrences.
kind: local-to-global
field: Combinatorial game theory and surface topology
status: conditional
checked: Codex proved the numerical split bounds and abstract bisimulation theorem in Lean. The reduction from surface move rules is by hand.
source: https://hexagonmath.org/2612.06821v1 §§3–5 and §4 bridge counterexample. Move types from https://arxiv.org/pdf/0812.0081 §§3–4. New estimate below.
found: 2026-12-26
---

## Statement

CHECKED extension of [split stabilization](split-stabilization.md) under the move hypotheses below. Fix a region in a finite configuration of ordinary degree-three Sprouts on closed surfaces. Vary only its capped genus, with boundary words, vertex identifications, orientability type, boundary orientations when applicable and all other regions fixed. Write $L$ for the sum of remaining lives of **distinct** vertices incident to this region, even if also incident to another. Compute $W$ by giving four units to each isolated vertex, three to each degree-one vertex and one **per incident corner** of each degree-two vertex. Dead vertices count zero. Use unsimplified boundaries. Set
$$
 F(n)=\sum_{j=1}^n\lfloor\log_2 j\rfloor,\qquad T=L+F(W).
$$
The game trees are bisimilar at orientable genera $g,g+1$ for $g\ge T$ and at nonorientable crosscap counts $c,c+2$ for $c\ge2T+1$. From $p$ initial spots take $T=3p+F(4p)$, of order $p\log(p+1)$. The paper's sharper linear estimates require other hypotheses.

CITED move description, Lemoine–Viennot §§3–4. A move uses two available ends in one region, possibly at the same vertex, draws a simple arc and inserts a new one-life vertex. External surfaces stay fixed. Write $O_g,N_c$ for capped orientable and nonorientable types. Joining two boundary components keeps the type and genus. On a single boundary the following replacements are permitted, with all listed indices legal whenever orientable genera are nonnegative and nonorientable counts positive.

- $O_g$ gives $O_{g-1}$ or $O_i+O_{g-i}$.
- $N_c$ gives $N_{c-1}$, $N_{c-2}$, $O_{(c-1)/2}$ or $O_{(c-2)/2}$, using only integral indices.
- $N_c$ can also split into $N_i+N_{c-i}$ or $O_i+N_{c-2i}$ in either order.

Require the same boundary cut, distribution of other holes, orientation choices and exterior updates to remain possible throughout each listed family. In the usual region model this follows by keeping the cut boundaries and gluing the cut arc back after replacing the capped child surfaces. For a split one can distribute the handles away from the marked boundaries. In the connected case keep the same two attachment intervals and their gluing direction. This uses the classification of compact surfaces with marked boundaries. No ambient homotopy class is prescribed for a move.

## Why it works

**CHECKED · The charge.** Count before deleting any inert regions. A chosen endpoint of degree zero or one costs at least one unit of $W$ in the total after cutting, since its weight changes from four to three or from three to at most two. Using a vertex twice costs at least two by the same degree count. An endpoint of degree two loses at least its chosen corner and dies. All unchosen corners partition between the children. The new vertex brings exactly two corners. Thus $W$ cannot increase in a connected update, and $W_1+W_2\le W$ in a split. An outside move can only remove lives at a shared vertex, which already has degree two.

A connected internal update reduces $L$ by one. At a split let $s$ count the live vertices common to both children, including the fresh one. They have degree two. Counting distinct lives in the union gives
$$
 L_1+L_2=L-1+s,\qquad s\le\min(W_1,W_2).
$$
If $a\ge b$, then $F(a+b)-F(a)-F(b)\ge b$ by pairing $a+j$ with $j$ for $1\le j\le b$. Hence $T_1+T_2+1\le T$. This pays for all the shared spots in the bridge example.

**CHECKED · Genus bookkeeping.** Use units $k$ for $O_k$ and $N_{2k+s}$ with fixed residue $s=1$ or $2$. A connected internal move uses zero or one unit. At a split $k=i+j+d$ in child units, with fixed cost $d\in\{0,1\}$ determined by the types and residues. For two nonorientable children the sum of their residues equals the parent residue plus $2d$. A mixed split preserves the residue. For every choice of these discrete data the children have thresholds $a,b$ with $a+b+d\le T$, or $a+d\le T$ for one child. An external move costs zero and keeps or decreases the marked threshold.

Compare $k$ and $k+1$ at $k\ge T$. In a split from the smaller position at least one child has met its threshold, so give it the extra unit. From the larger at least one child exceeds its threshold, so take a unit from it. The other child, including all shared lives, is identical in that comparison. Connected moves subtract the same cost. This proves the back-and-forth condition on this relation itself. Total remaining lives decrease each turn, so it gives equal canonical impartial game trees.

## Limits

[Lean source](../work/Splits.lean) and [axioms](../work/splits.log) check the integer inequalities and the two directions of the relation for every transition system satisfying the Templates hypothesis. Surface classification, the corner count and realization of those templates are hand inputs. The cited paper does not claim this bound. Extra restrictions on routing or a cut that can duplicate occurrences as well as labels require a new argument.

## Tried on

- Limit genus for surface Sprouts (2026-12-26) — CHECKED under the stated move model. In the bridge example $L=m+2$, $W=2m+2$, $W_1=W_2=m+1$ and $s=m+1$, so the fee difference covers the full duplication. The first test for a sharper bound is to follow this split by nonseparating cuts in just one child. No optimality or priority claim.
- Yang–Mills (2026-12-26) — ARGUED, no direct use. In a lattice decomposition, check if an interface variable comes from pre-existing occurrences or is copied anew. The latter breaks the charge. Even the former would require a separate estimate for the weights of all compatible branches.
