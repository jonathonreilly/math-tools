---
name: Simultaneous local losses from one maximal minor
does: Bound the sum of valuation penalties over all primes for a weighted choice of columns.
use_when: Local bases can change with the place but paying the size of a new determinant at each place is too costly.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the elementary determinant inequality using ideal norms. No replay of the passage to synthetic heights.
source: https://math.uwaterloo.ca/~mrubinst/alpoge_41_statements/forty-one-theorems.pdf §4.3, (4.2)–(4.3), and https://github.com/lsernau/abc-lean/tree/6b1a33c1a329/src/New/Model/Gaussian
found: 2026-12-22
---

## Statement

**PROVED** (matrix model). Let $V$ be a full row rank $r\times n$ matrix of integers of a number field $K$ of degree $d$. Give the columns real weights $\beta_i$. Over sets $I$ of $r$ columns with nonzero determinant put
$$J=\max_I\sum_{i\in I}\beta_i,\qquad \Delta_\mathfrak p=\max_I\left(\sum_{i\in I}\beta_i-\operatorname{ord}_{\mathfrak p}\det V_I\right),$$
with integral valuations. Then, writing $\|z\|_{\rm h}=\max_\sigma|\sigma(z)|$,
$$0\le\sum_\mathfrak p(J-\Delta_\mathfrak p)\log N\mathfrak p/d\le\sum_{j=1}^r\log\sum_i\|V_{ji}\|_{\rm h}.$$
Each local maximum can select a different basis.

## Why it works

**CHECKED** Fix one global maximizing set $I_0$. Its loss bounds each optimal loss from above by the valuation of the same minor. The weighted sum of those valuations is $d^{-1}\log|N_{K/\mathbb Q}\det V_{I_0}|$. Apply Hadamard to each embedding and bound the Euclidean row norms by the indicated row sums. For a single row $(2,3)$ with weights $(1,0)$ the only positive loss is 1 at 2, even though the locally preferred column can change.

## Limits

Integrality ensures nonnegative loss. Denominators require extra charges. This elementary model illustrates the budget behind the Gaussian construction. It does not assert that an arbitrary tensor functional admits the required adelic lift.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No use identified for continuous Wilson weights.
- Effective Diophantine approximation (2026-12-22) — ARGUED. Check whether simultaneous exceptional primes can be charged to a single minor before multiplying local constants.
