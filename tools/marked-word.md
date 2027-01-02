---
name: Simultaneous witnesses within one interval count
does: Finds an unmarked selection and nearby marked selections witnessing every omitted position.
use_when: Obstructions select one of their own elements and depend on interval counts by letter.
kind: counting
field: Discrete geometry
status: proved
checked: Codex reconstructed the gap involution and the boundary bijection
source: https://arxiv.org/pdf/2612.37321 Lemma 4.2 pp. 10–11
found: 2026-12-29
---

## Statement

PROVED. In a finite two-letter word mark any collection of nonempty subsets of positions. For each marked subset choose one distinguished member. There is an unmarked \(U\) such that each \(i\notin U\) is distinguished by some marked \(V_i\) satisfying
\[
\big||V_i|-|U|\big|\le1,\qquad
\big||V_i\cap I\cap B|-|U\cap I\cap B|\big|\le1
\]
for every interval \(I\) and either letter class \(B\).

## Why it works

PROVED. Sort stably by letter. Fix some positions permanently selected, label the other \(r\) positions free and precede their linear order with 0. Circularly arrange these \(r+1\) symbols. From each gap read clockwise, selecting a free symbol exactly when its linear predecessor comes earlier. Label a gap by the distinguished member of the selection or 0 if unmarked. Passing a free symbol adds it and drops its successor if present. Along the arc avoiding 0 each prefix count rises by zero or one, hence two selections differ by at most one on every sorted interval.

CHECKED. Over all fixed sets count circles with one gap omitted and the remaining labels exactly the free symbols. Modulo two this is \(a+b\), where the extra label is 0 for \(a\) and fixed for \(b\). A repeated free label offers two omissions. Nonconsecutive neighbors of the omitted gap can be interchanged in pairs since other readings preserve every predecessor comparison. For consecutive neighbors the retained label of the successor forces predecessor first. Delete the successor and fix it. This leaves a circle counted by \(b\), as the next symbol can use the old predecessor. Reinserting the extra fixed label immediately after its predecessor inverts this. The all-fixed empty reading adds one. Thus \(a\) is odd. Its zero gap works.

## Limits

ARGUED. A distinguished label outside its own subset breaks the deletion argument. The bound concerns counts, not symmetric difference. I did not verify the full geometric iteration.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. A bad plaquette need not be a selected site, and interval totals do not record holonomy.
- ARGUED · Exact Erdős–Szekeres conjecture (2026-12-29), open in the paper. Test whether witnesses can be reused without the loss from local path multiplicities. This lemma alone gives no such count.
