---
name: Amplifying linking by closing individual returns
does: Convert positive linking of short return loops into a quadratic lower bound for long trajectories.
use_when: An additive pairing is known on periodic pieces but the closing error for recurrent arcs is unclear.
kind: local-to-global
field: Contact dynamics
status: proved
checked: CHECKED by Codex for winding sign and the linear error count
source: https://arxiv.org/pdf/2612.41346 · §7 Lemmas 7.1–7.3, equation (46) and §§7.4–8, (48)–(49)
found: 2026-12-26
---

## Statement

**PROVED** in the proof of Theorem 1.4, in the following geometric form. Work in an oriented three-sphere. Two oriented arcs visit transverse disks $D_1,D_2$ with disjoint closures, in order at $x_0,\ldots,x_m$ and $y_0,\ldots,y_n$ respectively. Use segments between first and last visits. Close each consecutive segment back through a fixed point of its disk by two straight edges in disk coordinates. Assume opposite loops are disjoint, every cross linking number is at least one, and the opposite segment meets the first disk transversely at most $n+1$ times and the second disk is met by the first segment at most $m+1$ times. Close each whole arc instead by a disk path of absolute argument variation in turns (absolute net change) at most one about each opposite intersection. Require all these closures to avoid the opposite arc. Then
$$\operatorname{lk}(K_1,K_2)\ge mn-2(m+n+2).$$
For durations $T,S\to\infty$ with $m/T\to c_1>0,n/S\to c_2>0$ the lower limit after division by $TS$ is at least $c_1c_2$.

## Why it works

**CHECKED.** In each sum of return loops the inner spokes cancel as chains. Bilinearity gives $mn$. Replacing the last two spokes costs at most two per puncture of a disk since each edge winds by at most half a turn and the prescribed closer by at most one. Disjoint disks keep the two error counts separate.

**PROVED** in §7 for the crucial local input. In a long Reeb box use a Hamiltonian isotopy to join two pairs of endpoints while inserting negative relative winding ($W_1\le-5$) with a uniform lower bound on derivative winding. A long interval of positive linearized rotation absorbs that cost, preserving dynamical convexity. The new periodic pair links positively by Theorem 1.2. **CHECKED** in the oriented product box a positive full twist adds a meridian, so the old linking equals the new plus $W_0-W_1$, favorable since the original four edges have $W_0\ge-2$.

## Limits

Positivity of each return pair is essential. General dynamic convexity alone is not the extra uniform rotation hypothesis of Theorem 1.4. The visit densities may depend on the measures. I did not audit the Floer or holomorphic-curve inputs to periodic linking.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Generic loops in four dimensions do not carry this three-dimensional linking pairing.
- **ARGUED · Right-handedness for dynamically convex flows on the three-sphere (2026-12-26).** Test whether closing with bounded twist can preserve dynamic convexity without the extra linear rotation estimate. The general case is left open in §1.
