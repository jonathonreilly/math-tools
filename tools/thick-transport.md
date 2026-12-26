---
name: Thick membership through a nonexact equivalence
does: Pull a thick class back through an equivalence of underlying categories by testing all suspensions.
use_when: A comparison preserves represented maps and retracts but need not identify triangles or shifts.
kind: local-to-global
field: Triangulated categories
status: proved
checked: CHECKED here by constructing the retract using the difference map into the cone
source: [Family 319, §7, transport of thick membership](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Counterexamples-to-the-Hahn-Wilson-conjecture-at-height-two-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. If $F:\mathcal C\to\mathcal D$ is an equivalence of the underlying categories of triangulated categories and $\mathcal D_0\subseteq\mathcal D$ is thick, then the objects $X$ with $F(\Sigma^j X)\in\mathcal D_0$ for **every** integer $j$ form a thick subcategory of $\mathcal C$.

## Why it works

CHECKED. Given $A\to B\to C\xrightarrow{u}\Sigma A$, take a triangle $FB\to FC\xrightarrow{s}D\to FB[1]$. Exactness of represented sequences in the source, full faithfulness and essential surjectivity give $s=hF(u)$ for some $h:F(\Sigma A)\to D$. Take the fibre $P$ of $(s,-h):FC\oplus F(\Sigma A)\to D$. Octahedral composition with the first inclusion gives $FB\to P\to F(\Sigma A)\to FB[1]$. The pair $(1,F(u))$ lifts to $P$, splitting projection to $FC$. Thus membership of $FB,F(\Sigma A)$ suffices. Shift this argument by every integer and rotate. Zero, finite sums and retracts are preserved by equivalences.

## Limits

Testing only shift zero discards an input to the fibre triangle. A functor merely inducing injections on Hom sets need not transport the required factorization. This is a separate lemma in the paper. Its chosen comparison is stronger. I did not verify the external chromatic comparison.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. No equivalence of this sort has been given for the field or transfer constructions.
