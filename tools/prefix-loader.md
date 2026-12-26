---
name: A reversible loader inside a periodic program
does: Initialize any finite input from a common blank state without a separate initial time interval or overlapping inverse branches.
use_when: The motion must be periodic from its first period, but the simulated tape is input dependent.
kind: construction
field: Symbolic dynamics
status: proved
checked: Codex verified the two delimiter scans, the boundary case, the exact time count and the full image separation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Prefix-Instructions-and-Incompressible-Flows-September-27-2026/manuscript.pdf §7.2, repeated input insertion, §§3 and 5 for area changes | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Geometric-Programs-for-Solenoidal-Forcing-September-27-2026/manuscript.pdf §4.1, reserved loading branch in a reciprocal table
found: 2026-12-26
---

## Statement

**PROVED** A finite deterministic one-head tape machine on a two-sided blank tape with word \(w\), finite alphabet \(A\), blank \(b\in A\), displacements \(-1,0,1\) and terminal states with no outgoing rules has a partial two-stack prefix simulation. The start \((S,\#b^\infty,b^\infty)\) is independent of \(w\). The table depends on \(w\). All input cylinders are pairwise disjoint, and so are all image cylinders. Loading takes three applications. A work step leaving \(\ell\) explicit letters to the left takes \(2\ell+3\).

## Why it works

**CHECKED** Stack tops are first. Write \((L\# H b^\infty,R)\) at work times, where \(R\) begins at the current cell, \(L\) lists the explicit left neighbors and \(H\) lists past records. The two special letters \(\#,\diamond\) and one record \(h_j\) per primary row are outside \(A\). In the table below replace the indicated prefixes and leave suffixes intact. Each row instance has its own intermediate state \(F_j\) and remembers a successor \(q_j\). Write \(a\) for the read letter, \(d\) for the written letter, \(c\in A\), and \(\epsilon\) for an empty prefix.

| Row | Prefixes read | Prefixes installed in \(F_j\) |
|---|---|---|
| start from \(S\) | \((\epsilon,\epsilon)\) | \((\epsilon,\diamond w)\) |
| move right | \((\epsilon,a)\) | \((d,\diamond)\) |
| stay | \((\epsilon,a)\) | \((\epsilon,\diamond d)\) |
| move left | \((c,a)\) | \((\epsilon,\diamond c d)\) |
| move left at the delimiter | \((\#,a)\) | \((\#,\diamond b d)\) |

For the start, \(q_j\) is the original start state. In \(F_j\) transfer ordinary left letters to the right until \(\#\) appears. Replace it by \(\#h_j\) and enter \(G_{q_j}\). Transfer ordinary right letters back to the left until \(\diamond\) appears, then pop it and pass to \(q_j\). No rule targets \(S\).

Every primary image has right top \(\diamond\), unlike a loop into \(F_j\). At \(G_q\) the incoming left prefix \(\#h_j\) identifies its row, while loops have an ordinary left top. The sole entry to work state \(q\) is from \(G_q\). These distinctions hold even off the intended run. The two scans each move precisely \(\ell\) letters. A fixed initial control may therefore be included in a repeated time-one map.

## Limits

This scheme changes total prefix length. After gapped radix encoding one needs [normal compensation](normal-compensation.md). The reciprocal alternative in the second source translates a small separate loading rectangle into an unused incoming neighborhood of the initial state, which must have no predecessors. Check both positive margins before applying [seven shears](seven-shears.md). I did not audit the whole analytic realization here.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. A repeated transfer samples its whole state space. The common initial blank and an unused incoming region have no justified counterpart.
