---
name: Final-branch union and projection at degree equality
does: Turn an adaptive isolation test into a grid degree budget and rule out cheap columns by eliminating them.
use_when: Several final replies certify the same point and all earlier constraints on one path are linear membership tests.
kind: rigidity
field: Finite combinatorics
status: proved
checked: Codex · checked the two difference sets and the exceptional two-dimensional obstruction
source: https://hexagonmath.org/2612.09418v1 §§2–3 and §5, normalization and rigidity lemma
found: 2026-12-29
---

## Statement

PROVED · In $\mathbb F_5^d$ a deterministic tree tests $x=0$. A row $\ell$ returns an arbitrary point within $1/8$ turn of $\ell x/5$ modulo one. Correctness is required for every reply. Depth $t$ satisfies $3t-1\ge4d$ for $d>0$. At equality, on every path of midpoint replies $\sigma_i/10$ ($\sigma_i=\pm1$), orient rows by $\sigma_i$ and divide each column by its first nonzero entry. Every column occurs at least twice, and a two-entry column must be $(1,-1)$ in order.

## Why it works

A midpoint admits oriented residues $0,1$. For the fixed prefix of length $t-1$ take the union of the two last sets, allowing $0,\pm1$. This still isolates zero since both leaves must accept. Pad short paths by zero rows. For allowed sets $D_i$ multiply all excluded linear factors. Its grid sum is nonzero, whereas every monomial below degree $4d$ sums to zero. Hence the budget $\sum(5-|D_i|)=3t-1$ suffices only above the threshold.

CHECKED · A lone entry or two equal ones admit a unit vector. For entries $1,\alpha$ with $\alpha=\pm2$, eliminate that variable exactly by replacing the two constraints on residual forms $v_i,v_j$ with $v_j-\alpha v_i\in D_j-\alpha D_i$. For ordinary rows the set is $\{0,1,-\alpha,1-\alpha\}$ of size four. For a terminal second row it fills the field. Either way five degrees disappear for one lost dimension, impossible at equality.

## Limits

Earlier unions may introduce different subsequent rows. The degree bound alone is insufficient at $d=2$. Two independent initial rows would require the last form to take values $\pm2$ on both unit vectors and their sum, impossible. Dependent rows leave a kernel line. I did not audit the later weighted support count.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No evident application. The degree cost uses a finite grid and exact isolation.
