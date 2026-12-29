---
name: Finite recovery of coordinate sign orbits
does: Identify all real lattice competitors from a bounded prefix of one diagonal length spectrum.
use_when: An integral construction gives known isospectral copies but real competitors remain possible.
kind: rigidity
field: Geometry of numbers
status: proved
checked: CHECKED the carry argument, the two-square possibilities and the cancellation logic by hand.
source: https://doi.org/10.5281/zenodo.25651575 pp. 2–3, Lemma 2
found: 2026-12-26
---

## Statement

PROVED. For \(n\ge3\), \(Q(x)=\sum w_i x_i^2\), \(w_i>0\), assume \(c\cdot w=d\cdot w\) for nonnegative integer vectors and \(c_i\le160\) implies \(c=d\). Use e.g. \(w_i=n161^n+161^{i-1}\) for \(1\le i\le n\). Let \(8\mathbb Z^n\subseteq L\subseteq\mathbb Z^n\). If any real Euclidean lattice of rank \(n\) matches its squared-length multiset through
\[
 \max(256\max w_i,\ 16\sum w_i+128\max w_i),
\]
it can be placed between the same lattices with identical counts on each coordinate sign orbit. Then all lengths match and any isometry fixing the origin between the aligned lattices is a coordinate sign change.

## Why it works

PROVED. Lengths \(64w_i\) give candidate axes. The parallelogram law for their sums and differences forces the coordinate squares in each active position to sum to \(128=64+64\), so the axes are orthogonal. Align them. Cancel cosets of \(8\mathbb Z^n\) with matching absolute centered minima. At the first leftover minimum compare an integral representative \(x\) and a real \(v\). Test \(v\pm8e_i\) against the original list. The two integral squares in coordinate \(i\) sum to \(128+2x_i^2\) and differ by \(32v_i\). Other coordinates have equal squares.

CHECKED. For \(|x_i|=0,1,2,3,4\), the pairs are \((8-a,8+a)\) with \(a=|x_i|\), plus \((3,11)\) at one. The extra possibility gives \(7/2>1\). Equal total norm excludes any increase. The explicit weights work because dividing by the common large term first bounds then identifies the digit sum. A carry on the right would strictly lower it.

## Limits

Multiplicities, positivity and the sublattice inclusion are essential. The cutoff is large in absolute units. This does not imply recovery of the entire lattice up to signs.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. The prescribed Wilson action has no freely tunable separating diagonal weights.
