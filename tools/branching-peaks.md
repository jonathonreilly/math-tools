---
name: Counting input signatures by unforced branching gates
does: Bounds the number of singleton inputs a small monotone program can distinguish by counting branching signatures and their fibers.
use_when: A shared gate can increase the apparent distinguishing power of many inputs at once.
kind: counting
field: Monotone circuit complexity
status: proved
checked: Codex checked the first conflict, peak count, single entry and fiber arithmetic, and read the Lean definitions and rank argument. No build of the deposit.
source: https://doi.org/10.5281/zenodo.25646101 guide §§3.3–3.8, archive L_meta_94311.lean lines 3746–4159
found: 2026-12-27
---

## Statement

**PROVED** Work on inputs of size one or two from \([n]\), \(n\ge2\). Use a straight-line program of binary monotone AND and OR gates, starting with the membership bits. All gate tables on these inputs are distinct, nonconstant and different from the input tables. The output accepts exactly the pairs. Assume every gate except the output is read. Write \(f(w)\) for number of operand slots reading a wire. A gate is private to \(i\) when its only accepting singleton is \(i\), and shared if at least two singletons are accepted. Put
\[
r_i=f(x_i)+\sum_{g\ {\rm private\ to}\ i}(f(g)-1).
\]
If every \(r_i\ge2\) and the gate count \(s\) satisfies \(s+1\le2n+e\) for a nonnegative integer \(e\), then
\(n\le4+2e+\binom e2\).

## Why it works

**CHECKED** The first gate accepting \(\{i,j\}\) but neither singleton must be AND, with its operands accepting opposite singletons. Thus each input specifies a partial sign string on the AND gates where the two operands differ. Their completion cubes are disjoint. Counting live operand slots at \(i\) bounds its string length by \(r_i+\sum_{g\in X_i}(f(g)-1)\), where \(X_i\) consists of shared gates read at least twice and true at \(i\). Paying one read per nonoutput gate globally leaves
\(\sum(r_i-2)+\sum_{\rm shared}(f(g)-1)\le e\).

Let \(B\) count shared gates read twice or more. Close a seed set by firing ORs with one and ANDs with both operands in the closure. In topological order keep in \(X_i\) only gates not forced by earlier members. These peaks generate precisely the same branching signature. Count operand slots true at \(i\) outside the closure of \(X_i\). Every true gate outside needs at least one, and every peak needs another such slot because only lower seeds can force its operands. Outside the closure a live shared gate is read at most once. Subtract the number of live outside gates to get at most \(r_i\) peaks.

**PROVED** For \(r_i=2\) the empty signature has at most four inputs by the cube count. For a nonempty signature \(Z\), let \(A\) be the intersection of singleton supports of its gates. Discard AND tests with an operand true throughout \(A\) when separating members of \(A\). They cannot give opposite signs there. Count live slots outside the wires true throughout \(A\). For an input in the fiber every live branching shared gate belongs to \(Z\) and is common. Each live outside gate needs a live outside slot. Each remaining sign needs another, since the corresponding AND is false. Each common gate unforced by its common operands uses yet another. Thus the number of signs plus such entries is at most \(r_i\).

**CHECKED** If \(|A|\ge2\), no input is common and the earliest common gate is an entry. If it is the only entry, every later common gate is forced by earlier common operands. Up to the first common branching gate \(b\) these gates form a chain, since the sole read of each predecessor is exhausted by the next gate. Such a \(b\) exists because \(Z\ne\varnothing\). Every subsequent common gate is forced by \(b\) alone by induction, since the earlier chain cannot be read again. Thus \(b\) implies all of \(Z\) on singletons and has support exactly \(A\). With one entry a plain input (\(r_i=2\)) has at most one remaining sign, with two entries none. Disjoint completion cubes give fiber bounds two and one respectively. There are at most \(B\) double fibers since \(A\) then equals the support of a branching gate and determines \(Z\) as all branching shared gates whose supports contain \(A\). Singleton \(A\) already gives a singleton fiber.

**CHECKED** At most \(B+\binom B2\) nonempty signatures use at most two peaks. Add four empty, at most \(B\) extra copies and at most \(e-B\) nonplain inputs. Since \(B\le e\), the claim follows.

## Limits

**CITED** The deposit reports formal acceptance of the full crown statements. The separate port-tying reduction and the induction deleting low-read inputs were not independently verified here. This counting case alone does not give the full theorem. The crown circuit is tested only when exactly one left and one right input are on.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no use seen.
- **ARGUED** Exact monotone gate complexity of the threshold-two function (2026-12-27), open beyond this bound. First check that a stronger fiber argument beats the quadratic number of peak pairs. The present count permits nearly all pairs.
