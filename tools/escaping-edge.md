---
name: An escaping edge obstructs gluing modulo cycles
does: Constructs compatible classes with no global representative by moving a parity defect beyond every initial segment.
use_when: Agreement permits finite cycle corrections and the index order has uncountable cofinality.
kind: counterexample
field: Homotopy theory and inverse systems
status: proved
checked: CHECKED by Codex the triangle, finite-support argument, directed extension and countable contrast. Homotopy-fibre machinery taken as CITED.
source: https://hexagonmath.org/pdf/2612.06486v1 §§2–3, Lemmas 2.1–2.2, Proposition 2.3 and Lemma 3.1, pp. 4–8
found: 2026-12-26
---

## Statement

PROVED. Let \(\kappa\) be an ordinal of uncountable cofinality. Use symmetric difference throughout. Write \(N\) for finite subsets of \(\kappa\), \(L\) for finite simple graphs on \(\kappa\) of even degree at every vertex, and \(y(i)\) for a neighbor set. Set
\[
 A_\alpha=N^\alpha/\{(y(i))_{i<\alpha}:y\in L\},\qquad 0\le\alpha\le\kappa .
\]
Restriction gives a map \(A_\kappa\to\lim_{\alpha<\kappa}A_\alpha\) which is not onto.

## Why it works

CHECKED. At stage \(\alpha>0\) put \(\{\alpha\}\) in row zero and nothing elsewhere. At stage zero take the unique class. For \(0<\alpha<\gamma\), the triangle \(0,\alpha,\gamma\) corrects the difference on rows below \(\alpha\). A global array \(c\) would have only finitely many nonempty positive rows below each \(\alpha\) since a correcting graph is finite. Infinitely many would include countably many bounded in \(\kappa\). Choose \(\alpha\) above every nonempty row and every entry in those rows. Its correcting graph would have exactly one crossing edge, impossible since summing degrees on the initial side counts internal edges twice.

PROVED application. Use \(V=\bigoplus_{i<\kappa}\mathbb F_2 t_i\) and the pairing \(t_i\cdot y=y(i)\). For \(p,q\ge1\) take the homotopy fibre of the induced cup-product map \(K(V,p)\times K(L,q+1)\to K(N,p+q+1)\), where \(K\) denotes an Eilenberg–Mac Lane space. On \((\bigvee_{i<\alpha}S^p)\times S^q\), fix base classes given by the \(t_i\) and zero. The possible pointed lifts up to homotopy are \(A_\alpha\). Loops in the second factor translate by cup product with the first class, and products internal to the wedge vanish. This realizes the algebraic obstruction in maps of spaces.

## Limits

CHECKED. At \(\kappa=\omega\), the infinite path through consecutive integers supplies a global array of neighbor sets. Close the path from 0 through \(\alpha\) by the edge back to 0 to obtain each correction (empty for \(\alpha=1\)). The obstruction disappears.

PROVED variant for a directed poset \(D\) with no countable cofinal subset and \(o\in D\). No finite graphs \(z_d\) on \(D\) have odd-degree set \(\{o\}\triangle\{d\}\) and differences \(z_d\triangle z_b\) supported on vertices \(\ge d\) for \(b\ge d\). Close a countable set \(A\) containing \(o\) recursively under endpoints of \(z_a\) and a point not \(\le a\) for each \(a\in A\). Choose \(g\) below no member of \(A\). Restrict \(z_g\) to \(A\), obtaining \(w\). Comparing via a common upper bound of \(a,g\) shows \(z_a\triangle w\) has both ends of each edge above or equal to \(a\). Thus every member of \(\{o\}\triangle\partial w\) dominates every \(a\in A\), impossible since this set is odd and \(A\) lacks a greatest element.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED failed index test. A countable cutoff tower does permit the infinite-path repair. This example cannot obstruct compatibility on that tower.
