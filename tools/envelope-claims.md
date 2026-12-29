---
name: Combining conditional wins by the intersection of reply sets
does: Compress a strategy against arbitrary single replies into a reusable directed acyclic graph of finite sufficient conditions.
use_when: The adversary may play anywhere and continuations need different clean regions but share one enabling move.
kind: computation-to-proof
field: Positional games
status: proved
checked: Codex checked the strategy implication by hand, parsed the 21 table anew and kernel-checked a mask derivation in Lean 4.33.1.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Snaky-in-21-Maker-moves-September-25-2026/article.pdf (§2, combination and bases, §§3–4, reconstruction and strategy) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Snaky-in-21-Maker-moves-September-25-2026/build/templates.tex#L1-L105
found: 2026-12-28
---

## Statement

PROVED. On an infinite set two players alternately take one previously unowned point, permanently. Maker wins on owning any one of a fixed family of finite target sets. At any Maker turn let \(M,B\) be the two finite disjoint holdings. A claim \((A,T,h)\), finite \(A\subseteq T\), integer \(h\ge1\), promises a win already or in at most \(h\) new Maker moves whenever \(A\subseteq M,\ B\cap T=\varnothing\).

Given any nonempty finite list of valid claims and a pivot \(p\), the following claim is valid.
\[
 T=\{p\}\cup\bigcup_iT_i,\qquad
 A=\left(\bigcup_i A_i\ \cup\ \bigcap_iT_i\right)\setminus\{p\},\qquad
 h=1+\max_i h_i .
\]
On Breaker's turn, with \(A\cup\{p\}\subseteq M\) and \(B\cap T=\varnothing\), the budget drops to \(h-1\). Seed with a target missing at most one point, envelope the target and height one. Transport by any symmetry preserving the target family.

## Why it works

CHECKED. Take \(p\) if free. If already owned take any fresh point and count the move. All child requirements and every point common to their envelopes are now owned. One legal reply misses some envelope, and that child inherits avoidance of **every** older Breaker point. Select the first such child unless already done. This also proves the other turn assertion.

For storage write \(A_i=P_i,\ T_i=P_i\cup E_i\), allowing overlap. With \(U=\bigcup P_i,\ V=\bigcup E_i,\ J=U\cup\bigcap E_i\), store \(P=J\setminus\{p\}\), \(E=(V\setminus J)\cup\{p\}\). Outside \(U\) the two intersections agree. Disjoint ownership makes avoidance of \(P\) automatic. See [25-move appendix, reduced composition](https://github.com/openai/math/blob/25d68c071b/preprints/Snaky-in-21-Maker-moves-September-25-2026/build/route25.tex#L20-L72).

## Limits

For a finite board ensure enough free points for all replacement moves. More than one adversary claim per turn requires excluding small transversals of the surviving envelopes. Minimality does not follow. CITED by the paper, Sieben's earlier proof trees use related continuation territories.

## Tried on

- Snaky (2026-12-28) — CHECKED. Use translates and signed coordinate permutations of \(\{(0,0),(1,0),(2,0),(3,0),(3,1),(4,1)\}\). The [21-move table](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Snaky-in-21-Maker-moves-September-25-2026/verification/certificate.txt) has 722 numbered combinations, 898 inline ones and 4,089 references. [New parser](../work/reconstruct.py) and [absolute cell calculation](../work/reconstruct.log) give 53,823 placed nodes. Excluding the central pivot, the final intersection sizes after 4, 8, 16, 20, 28 and 32 children are 35, 31, 21, 12, 4 and 0. At most 40 cells are taken before the last Maker move, so replacements fit in the 251 cells.
- CHECKED in Lean. [Rules](../work/Rules.lean) encode a nonempty family by union of requirements, union and intersection of envelopes, and maximum height. A 33-by-33 bit grid accommodates displacements from a pivot. The two translation masks exclude row wrap and vertical clipping. A singleton conclusion has equal union and intersection. [Generated derivation](../work/Certificate.lean) gives a family with empty requirement, common envelope of 251 cells inside a 17-by-17 board, and maximum height 21. [Serial module checker](../work/check.py) and [log](../work/check.log) cover 10,243 oriented claims and the endpoint using only propext. The kernel establishes existence in this calculus. Parsing fidelity, set interpretation of bit operations and strategy soundness were checked by hand or script. The authors' [formal supplement](https://github.com/openai/math/blob/25d68c071b/preprints/Snaky-in-21-Maker-moves-September-25-2026/build/formalization.tex#L1-L24) covers the earlier 35 table. I did not recompute the 25 or 35 tables.
- Yang–Mills (2026-12-28) — ARGUED, no direct use seen. A continuation avoiding one move gives no summed weight bound for simultaneously bad plaquettes.
