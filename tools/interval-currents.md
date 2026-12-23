---
name: Modular boundary currents with edgewise interval bounds
does: Realize every prescribed boundary modulo one exactly when interval lengths pass partition tests.
use_when: An integral ambiguity in divergences can be chosen before enforcing edge caps.
kind: construction
field: Graph theory and electrical networks
status: proved
checked: Codex checked both directions, the limiting conductances and orientation rounding.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000215-modulo-orientations-from-networks/modulo-orientations-from-networks.pdf (§§3–4, pp. 7–9, Theorem 3.1 and Lemmas 3.2–3.3)
found: 2026-12-22
---

## Statement

**PROVED.** Fix a finite loopless multigraph on at least two vertices, reference directions, and closed bounded edge intervals \(I_e\) of lengths \(s_e\ge0\). Write \(\partial\) for outgoing minus incoming current. For every real vertex vector \(y\) of sum zero there exists \(h_e\in I_e\) with \(\partial h-y\) integral if and only if for every partition into \(k\) nonempty parts the crossing edges have total length at least \(k-1\).

## Why it works

**CHECKED.** Translate to centered intervals, adjusting \(y\). Remove one vertex coordinate and let \(b_e\) be the reduced incidence columns. For positive conductances put \(L=\sum c_e b_e b_e^\top\). On the allowed integer translates of the reduced \(y\), minimize \(z^\top L^{-1}z\). Compare with both \(z\pm b_e\). This bounds
\[
 |h_e|=|c_e b_e^\top L^{-1}z|\le c_e b_e^\top L^{-1}b_e/2.
\]
These currents have reduced boundary \(z\), and the omitted congruence follows by summation.

**CITED and proved as used.** By Nash-Williams–Tutte, replacing edge \(e\) by \(\lceil js_e\rceil\) copies gives \(j\) edge-disjoint spanning trees. Their average incidence has entries at most \(s_e+1/j\). Mix in weight \(1/j\) of a full-support tree distribution. Realize the new marginals \(w\) as the leverages above by minimizing \(\log\det L-w\cdot\log c\). The tree expansion is a log-sum-exp of centered tree scores. A positive weighted mean of zero bounds all scores below once they are bounded above, giving compactness in score space. Pass to a subsequence of currents, since conductances themselves may degenerate.

Conversely assign the first \(k-1\) parts boundary sums just above half their incident capacity and put the balancing sum on the last. Each prescribed sum must drop by at least one under the congruence. Summing and sending the excess to zero gives the partition test.

## Limits

This is a universal boundary criterion. One prescribed boundary can be easier. For a current in \([0,1]\) with integral boundary, fractional edges contain a cycle, so cycle adjustments reach a binary current with unchanged boundary. This last argument needs the graph incidence structure. I did not verify the later low-connectivity refinements.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, diagnostic only.** Try routing a prescribed center twist in an auxiliary abelian graph. A single insufficient partition kills universal routing. Even perfect routing controls no Wilson action or entropy and is equally available to U(1).
- **Tutte's five-flow problem (2026-12-22), ARGUED, open direction.** Interval \([1/5,4/5]\) and integral boundary suffice after rounding. The singleton partition of a cubic graph gives \(9|V|/10<|V|-1\) for more than ten vertices. A proof here must exploit the particular boundary.
