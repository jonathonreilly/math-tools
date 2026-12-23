---
name: Polynomial replay with two occupied registers
does: Evaluate nested recurrences while restoring arbitrary live register contents.
use_when: Intermediate vectors are expensive to store and block updates have low degree on a full finite vector space.
kind: computation-to-proof
field: Space complexity
status: proved
checked: Codex by hand, checked the arbitrary-initial-state induction and restoration
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000162-ram-time-in-less-space/tex/procedures.tex#L5-L85 (Algorithm and correctness proposition. Stack count in space.tex lines 23–30)
found: 2026-12-22
---

## Statement

PROVED application of the Cook–Mertz identity (CITED). Let $F$ have characteristic two and order $q$. Fix $Y_0=0$ in $F^m$, $Y_j=P_j(Y_{j-1})$ with polynomial maps of total degree $\le q-2$. Assume the coordinates of $P_j(A)$ can be evaluated one at a time, leaving both registers unchanged, independently of the other register's contents. For any initial pair $(A,B)$ a recursion of depth $j$ plus the coordinate evaluator's stack implements $(A,B)\mapsto(A,B+Y_j)$ with only two shared vector registers and scalar and index storage per frame.

## Why it works

CHECKED. At zero do nothing. For each $c\ne0$, scale $A$ by $c$, recursively add $Y_{j-1}$ into $A$ borrowing $B$, then add $P_j(A)$ into $B$ coordinatewise. Repeat the recursive call with the now changed $B$, and undo the scaling. By induction this restores $A$ exactly. The sum of $P_j(cA+Y_{j-1})$ is $P_j(Y_{j-1})$ since only degree zero survives. To read a coordinate, save that coordinate of $B$, call the routine, add the changed coordinate to the saved one, and call again to restore $B$. The source uses earlier epochs for the nested reads, so termination is well founded.

## Limits

There are $2(q-1)$ recursive calls per nonzero level before coordinate costs. A map specified only on valid states needs an extension meeting the degree bound. The RAM proof uses a sum over guessed reads, of which only the correct history survives there. I did not check the entire machine encoding.

## Tried on

- Yang–Mills (2026-12-22) — No analytic gap use. For exact finite certificate evaluation, exponential replay time is a quick reason to reject a proposed low-memory implementation on this machine.
- Time–space simulation for random-access machines (2026-12-22) — ARGUED, open. Test whether more levels can be nested without growing the coordinate evaluator's stack.
