---
name: A two-rail cyclic shift under symmetric ternary rules
does: Realize an oriented shift on a simple undirected cubic graph in one synchronous step.
use_when: Local update rules cannot distinguish predecessors from successors but the initial encoding is free.
kind: construction
field: Boolean dynamics
status: proved
checked: Codex checked all six update formulas and the permanent edge connector by hand.
source: https://arxiv.org/pdf/2612.36516v1 §4 pp. 5–6, Lemmas 4.1–4.2
found: 2026-12-28
---

## Statement

PROVED. For \(n\ge3\), take six vertices \(u_i,v_i,p_i,q_i,c_i,d_i\) per cyclic position. Connect each of the \(u,v\) rails cyclically. Within each position add \(up,vq,pc,pd,qc,qd,cd\). This connected simple graph is cubic. The simultaneous update of every vertex from its three neighbours implements \(x'_i=x_{i-1}\) on the following encoded words, in the vertex order just given.
\[
 \begin{array}{c|cccccc}
 \mathrm{XOR}&x_i&x_i&x_{i+1}&x_{i+1}&0&0\\
 \mathrm{exactly\ two}&x_i&1-x_i&1-x_{i+1}&x_{i+1}&1&1
 \end{array}
\]
XOR outputs the parity of the neighbours, and the second rule outputs one iff exactly two neighbours are one.

## Why it works

CHECKED for XOR the successor input occurs twice at each rail and cancels. The two auxiliaries read two equal bits and zero. For exactly two the successor and its complement contribute one, leaving the predecessor to decide. The pair \(p,q\) each see two permanent ones so complement their rail bit. Each auxiliary sees one active among \(p,q\) and its active twin.

To combine modules of a common rule cyclically, subdivide each permanent edge with three vertices \(a_i,b_i,h_i\) at the permanent bit and add \(z_i\) adjacent to \(a_i,b_i,h_{i+1}\). Set \(z_i=0\). The new path vertices see two permanent bits and zero, and \(z_i\) sees three permanent bits. This preserves the product trajectories and connects the modules.

## Limits

Requires synchronous updates and the encoded subspace. An arbitrary graph state may not have shift dynamics. The construction does not address robustness to bit errors.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Exact periodic shift dynamics do not give a positive transfer contraction.
