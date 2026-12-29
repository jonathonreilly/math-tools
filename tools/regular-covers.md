---
name: A unique doubled coordinate from regular extensions
does: Force the exact support and magnitudes of a nonuniform elementary dependence by comparing its one-dimensional extensions.
use_when: All immediate cofaces are regular but their intersection may fail to be.
kind: rigidity
field: Polyhedral combinatorics
status: proved
checked: Codex checked the support restriction, separation of repeated magnitudes and the mod-four obstruction. No check of all hardness gadgets.
source: https://github.com/EliotCassidy/Maths/blob/fe8c7b9eac40ecb07ff904ee09d1aaf987ad9595/box-perfect-graphs/recognition/recognition.pdf §2, Lemmas 2.1–2.2 and Theorem 2.3, pp. 3–6
found: 2026-12-28
---

## Statement

**PROVED.** A vector is elementary in a real subspace if nonzero and support-minimal among nonzero vectors. Call a subspace regular if each elementary vector has constant absolute value on its support. Suppose $L\subseteq\mathbb R^m$ has codimension $r\ge3$ and lies in regular subspaces $L_i$ of dimension $\dim L+1$ whose sum is $\mathbb R^m$. If an elementary $d\in L$ has unequal nonzero magnitudes then its support $D$ has size $r+1$, $L+\mathbb R^D=\mathbb R^m$, and up to scaling its nonzero magnitudes are $1,\ldots,1,2$.

## Why it works

**CHECKED.** $L\cap\mathbb R^D=\mathbb Rd$ by cancellation. Every $U_i=L_i\cap\mathbb R^D$ must be a plane or $d$ remains elementary there. Thus $L_i=L+U_i$, whence the support size and $\sum U_i=\mathbb R^D$. The planes are regular by restriction. In a row basis $(d,h_i)$ any nonzero two-column determinants agree in magnitude (annihilate one column to get an elementary vector, then connect bases by exchanges). Normalize two columns to the identity. Up to sign only one extra diagonal is possible, since using both gives determinant two. Every pair of positions must be separated onto distinct lines by some plane, else the corresponding coordinate ratio holds on the whole sum.

At least four positions share at most three magnitudes. Separate two equal ones. There must be three lines since a different magnitude is present. The signed three-term relation gives magnitudes $a,b,a+b$ with $a,b>0$, so $a=b$. In any plane the larger value can then occur on just one line. Separation forbids its repetition.

## Limits

**CHECKED.** The codimension hypothesis is used at the repetition step. In three coordinates the line spanned by $(1,2,3)$ lies in the single regular plane $x+y=z$ but that plane alone does not span the ambient space. A spanning hypothesis cannot be inferred from the existence of an extension.

**PROVED** for a maximal bad face, covering directions span by the quotient tangent cone. In a binary tight-clique basis with integer right inverse obtained from a flag, take the first change of determinant magnitude along exchanges from an odd basis. The entering coefficient divides the old determinant, so the doubled index is old. Deleting it from the circuit gives the binary dependence $C$. A binary row functional killing $C$ columnwise and selecting the doubled column yields even marked degrees and total incidence $2\bmod4$ by pairing its integer lift with $d$.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct use without a support-minimal linear obstruction and verified regular extensions.
- Box-perfect recognition (2026-12-28) · **PROVED** use in Theorem A. If the marks are an even symmetric difference of stable transversals, every tight clique at their average meets them evenly. A unimodular tight basis would give an integral solution with the same row sums as half the marked indicator on marked columns. Summing the selected rows gives even on the left and odd on the right.
