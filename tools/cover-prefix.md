---
name: Prefix accounting for minimal box covers
does: Orders active coordinates so that enough original boxes can be encoded at each prefix with few unseen coordinates.
use_when: Minimal subcovers in different slices reuse boxes and a global size bound loses their order.
kind: counting
field: Combinatorics
status: proved
checked: Codex checked the first-visit charge for each kind of child and the simultaneous arity test.
source: https://github.com/jrusakie/erdos-1189/blob/1d0634f03ba9b595323786302f77a6add4ec4b3b/1189.pdf pp. 3, 8–9 and §9, Lemmas 4 and 8, Proposition 9
found: 2026-12-26
---

## Statement

**PROVED** In a finite product of alphabets \(p_j\ge2\), a box fixes single letters on a subset of coordinates. Start with an inclusion-minimal indexed cover by \(k\) boxes. Call a coordinate active if any box currently fixes it. The arity is the number of coordinates the box still fixes. In each nonsingleton node split on an active coordinate, choose one representative specifying each letter but one, then take a minimal restricted subcover on each slice. Visit omitted letter first, depth first. List coordinates \(j_i\) by first split. For every prefix of length \(t\), the distinct original indices either supported entirely in this prefix or chosen as representatives at the first splits so far number at least \(\sum_{i\le t}(p_{j_i}-1)\).

One can split so that ordering letters by decreasing minimum current representative arity (absence is infinity), the \(\ell\)-th minimum in that order is at most \(\lfloor\log_\ell k\rfloor\) simultaneously for \(2\le\ell\le p_j\). Omit the first.

## Why it works

**PROVED** Every nonempty set \(U\) of active coordinates meets strictly more than \(\sum_U(p_j-1)\) boxes. Otherwise take a minimal violation. By subtracting the bound for its proper complements, Hall's theorem matches touching boxes to \(p_j-1\) slots per coordinate. Choose a letter avoiding the assigned boxes at each coordinate. Boxes ignoring \(U\) would already cover everything.

**CHECKED** Private points ensure every box survives in some child. Stop just before entering the last first split's children. Count indices touching a coordinate first discovered in each visited subtree. A completed child with discoveries gives one surplus by strict expansion. Later discoveries cannot occur on any earlier completed child's box. A completed child without discoveries supplies a box specifying its parent letter, since otherwise the parent cover was redundant. An unvisited child supplies its representative. All except the current child thus pay one extra at a first split. The stopping node pays from its own representatives.

If no split met the arity requirement, independently sample from a violating initial list of length \(\ell_j\) at every active coordinate. Every surviving box of arity \(r>0\) has \(\ell_j^r>k\) on every fixed coordinate, hence probability below \(1/k\), impossible.

## Limits

Fixed-assignment minimality suffices. A node with a whole-product box stops. The sharper asymptotic count uses a separate local lemma for shorter representatives, which I did not audit in full.

## Tried on

- Erdős 1189 (2026-12-26) — PROVED encoding for prime-power digit supports.
- Yang–Mills (2026-12-26) — ARGUED no direct transfer. A weighted polymer family need not be a minimal cover with a private point per polymer.
