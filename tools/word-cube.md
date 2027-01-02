---
name: Polynomial returns from repeated occupancy words
does: Finds nearby returns for sums over actual occupied positions under nested rounding tests.
use_when: Extra points break consecutiveness and test coefficients may depend on the start.
kind: local-to-global
field: Additive combinatorics
status: proved
checked: Codex reconstructed the translation term and the rounding tolerance by hand.
source: https://github.com/Javilop/erdos-839-consecutive-sums/blob/bd93677111a708b203190cc7e8c383d30b802e46/paper.pdf pp. 2–3, Lemmas 2–3 and Theorem 4
found: 2026-12-26
---

## Statement

**PROVED** Fix a finite list of expression trees made from a variable \(t\), arbitrary real constants, addition, multiplication and nearest-integer rounding (ties up). Every rounding argument and every final expression must vanish at zero. Fix \(\epsilon,\delta>0\), integers \(Q,m\ge1\). There are \(M,N_0\) depending only on these data and the trees. For any \(A\subseteq\mathbb N\) in an interval of \(N\ge N_0\) positive integers, fewer than \(\delta N\) starts \(x\in A\) in the interval can fail the following test.

For every allowed choice of constants there are \(m\) positive steps of total at most \(M\) with distinct subset sums. At every nonempty subset sum \(s\), \(x+s\in A\) in the interval, \(Q\mid |A\cap(x,x+s]|\), and every expression evaluated at \(D=\sum_{v\in A\cap(x,x+s]}v\) lies within \(\epsilon\) of an integer.

## Why it works

**PROVED** Choose offending coefficients separately at each bad start. On the dense set of bad starts fix the prefix count mod \(Q\). To extend an \(r\)-step cube of span \(R\), pigeonhole the next \(R\) occupancy bits and starting residue mod \(R+1\). If the remaining density is \(\gamma\), intervals of length \(\lceil4/\gamma\rceil\) supply linearly many pairs with a common difference \(d>R\). Keep their left ends. The translated copy has every old vertex and the same word.

**CHECKED** Traverse final steps in descending order. If the original step \(i\) has count \(w_i\) and sum \(u_i\), after larger steps it contributes \(u_i+w_i\sum_{j>i}d_j b_j\) when taken. Thus \(D=\sum_i u_i b_i+\sum_{i<j}w_i d_j b_i b_j\). Insertions are already counted.

**CITED** Use finite unions (Hindman) to obtain disjoint blocks whose nonempty unions have fractional parts in the same tiny cell. **CHECKED** For degree \(d\) with zero constant, the alternating difference on \(d+1\) blocks leaves one unmatched cell representative modulo one. Cell width \(\tau/2^{d+2}\) puts all values within \(\tau\) of integers. With \(2^{d+1}\tau<1\), rounded face differences are integers of magnitude below one, so degree survives. Iterate inside out, choosing the starting dimension backwards.

## Limits

The bounds can grow enormously. Rounding away from zero at the empty vertex invalidates the argument. I did not verify the separate nilmanifold extension.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Exact repeated finite words do not model continuous Haar links, and refining a discretization loses uniformity.
- Erdős 839 (2026-12-26) — PROVED in §4 for omissions from a polynomially perturbed linear model. The unrestricted density question lacks such a model.
