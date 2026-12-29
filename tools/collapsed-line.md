---
name: A closed birational family with an attractive point
does: Embed a plane with one line collapsed into the topology of a ruled birational group.
use_when: A fiber admits rational scalings but closedness in the family topology is unclear.
kind: counterexample
field: Birational geometry
status: proved
checked: CHECKED by Codex for fibers, proper closed subset and projective incidence
source: https://arxiv.org/pdf/2612.40718 Example 2.10, Lemmas 2.11–2.12 and §3
found: 2026-12-26
---

## Statement

PROVED. Let $X$ be smooth irreducible projective of positive dimension over an algebraically closed field and $u\in k(X)$ nonconstant. In the Demazure–Serre topology on $\mathrm{Bir}(X\times\mathbf P^1)$ the maps fixing $X$ and scaling homogeneous fiber coordinates by $(au-b,au-c)$ form a closed irreducible subset as $[a:b:c]$ varies outside $[0:1:0],[0:0:1]$. It is a topological quotient collapsing $b=c$ to the identity and injective elsewhere. Every infinite relatively closed subset contains the identity, and one such subset is proper.

## Why it works

PROVED. Put $D$ equal to the poles of $u$. Choose $A,A+D$ very ample. Multiply both functions by a common nonzero section of $A$ and one linear fiber form. They are hyperplane sections for the Segre embedding by $(A+D,1)$. Multiplying the corresponding two coordinate blocks produces a linear embedding of the parameter plane into quadratic tuples. Restrict to the birational locus and apply closedness of its evaluation onto the birational group (CITED Prop. 2.9).

CHECKED. Off the diagonal a nonconstant ratio recovers its zero and pole after setting $a=1$. Constant nonidentity ratios recover $[0:b:c]$. The removed points miss the collapsed line, so the projective closure of every infinite closed preimage meets that line inside the domain. The image of $a=0$ is infinite, closed and proper.

## Limits

CITED. Lemma 2.6 excludes this topology on a closed irreducible subset of an ind-variety. I did not check the two imported topology theorems.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. The quotient topology controls incidence, with no measure bound.
