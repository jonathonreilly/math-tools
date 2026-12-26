---
name: Median split of chords for short directed paths
does: Orient a Hamiltonian subcubic graph with diameter at most the floor of three quarters of its order plus one quarter of its degree-two count.
use_when: A cycle and a matching are available and a shortcut in one direction might spoil return distances.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked chord charging, cross-arm parity and the long return count
source: https://arxiv.org/pdf/2612.40225v1 Theorem 1.2 and §3.2 pp. 3–4
found: 2026-12-26
---

## Statement

PROVED · Let \(G\) be a finite simple Hamiltonian graph with maximum degree at most three, \(n\) vertices and \(h\) of degree two. It has a strong orientation of diameter at most \(\lfloor(3n+h)/4\rfloor\). With no chords direct the cycle cyclically. Otherwise take a chord \(st\) maximizing the shorter cyclic distance. Direct both arms from \(s\) to \(t\), and \(t\to s\). Direct every same-arm chord forward. Order the \(c\) cross chords along the shorter arm and direct the first \(\lfloor c/2\rfloor\) toward the longer arm, the rest back.

## Why it works

CHECKED · On an arm with \(m\) internal vertices, \(r\) of degree two, a shortest forward path between internal vertices has at most \(A-j\) vertices, \(A=(3m+c+r)/4\), where \(j\) counts degree-two and cross ends outside the index interval. Each unused internal chord has an end off the path. Used chords skip disjoint nonempty intervals. Each charge uses a vertex other than those \(j\), with at most two charges per vertex. Hence \((m-c-r)/2\le2(m-|V(P)|-j)\).

For a cross trip an available forward shortcut saves the opposite half of the ordered ends. If none is available, every candidate has a missed end on the route via the return chord. Thus either direction costs at most \(A_x+A_y+1-\lfloor c/2\rfloor\le(3n+h)/4\). Forward and short-arm return trips satisfy the same bound directly (short arm length at most \(n/2\)).

For a backward trip on the long arm concatenate shortest forward pieces via \(t\to s\). If its length is \(L\), count cut edges from both sides to get \(4L=3n-h+2h_P-6+2(e_1-e_2)\), with \(h_P\) its degree-two count, \(e_1\) extra induced edges and \(e_2\) edges outside. For \(a\) internal short-arm vertices every long-arm chord spans at most \(a+1\) steps by maximality. Thus at most \(a+1\) chords bridge the pieces, plus one possible cycle edge, while \(e_2\ge a-1\).

## Limits

Requires a Hamilton cycle as input for this construction. I did not check the entire induction for general bridgeless cubic graphs. Parallel edges can invalidate the skipped-vertex charge.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen. Directed graph diameter gives no bound here on a weighted transfer operator or its trace.
