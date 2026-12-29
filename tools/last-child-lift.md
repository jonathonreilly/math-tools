---
name: Lifting marginal equidistribution through a last child decomposition
does: Recover two joint distributions from a one-variable series and a separable recursive split.
use_when: One statistic follows the last subtree while another counts attachments to the root.
kind: counting
field: Enumerative combinatorics
status: proved
checked: Codex checked the trivial subtree convention, elimination and formal uniqueness by hand.
source: https://hexagonmath.org/2612.07533v1 §§2–3, equations (1)–(7), pp. 2–4
found: 2026-12-27
---

## Statement

**PROVED** Use rooted ordered trees with nonnegative integer labels. Leaves have zero, a nonleaf root has one plus its child sum, every other node has at most one plus its child sum. Let R be the root label, S its number of children, Z the number of zeros on the rightmost path, A the number there at most their child sum. All statistics are zero for the singleton. Weight by t per edge, let Φ(x)=Σ t^{edges}x^R, M=Φ(1), D_y=M−y(M−1). Then the series for x^R y^Z and x^A y^S both equal 1+y(Φ(x)−1)/D_y. That for x^Z y^S equals 1+xy(M−1)/(D_x D_y).

## Why it works

**CHECKED** Detach the last child and reset both component roots, giving left tree U, last tree V and a former label i from 0 to R(V). The extra zero is [i=0], the extra moderate node is [V singleton or i<R(V)]. The degree increments on U alone. Thus the series G for (A,S) satisfies M(G−1)=yG(1,y)(Φ(x)−1), using the **CITED** marginal A≡R in law. Geometric summation with W=Φ+x−1 gives (x−1)(Φ−1)=tW(xΦ−M). Substitute into the identity for G. It obeys the same equation as the series F for (R,Z),
\[
 (x-1)(F-1)=tW[(x-1)yF(1,y)+x(F-F(1,y))].
\]
Polynomial coefficients allow cancellation of x−1 and t advances the recursion. Putting x=1 in the separated identity recovers G(1,y)=M/D_y. Separate again for (Z,S) using the recovered marginal.

## Limits

**ARGUED** No joint independence is implied. The increment on the final branch must be independent of U. I did not replay the underlying involution or the paper's Lean project.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A plaquette shared by two pieces obstructs the required scalar factorization.
