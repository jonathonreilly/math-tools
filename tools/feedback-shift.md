---
name: Cutting feedback by a rank-one change of clock
does: Trade linear feedback states for a sparse transfer plus a rank budget shared across replicas.
use_when: A lower bound for low rank plus row sparsity needs to survive feedback.
kind: comparison
field: Linear complexity
status: proved
checked: Codex verified triangularity, rank accounting, dependency depth and the limiting rescaling.
source: "[Time expansion lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-logarithmic-exponent-of-finite-Fourier-transforms-November-24-2026/build/quotient.tex#L189-L239)"
found: 2026-12-26
---

## Statement

PROVED. Over any field consider $s$ scalar states $v=Cv+Ax$ with $I-C$ invertible, each row of $[C\ A]$ supported on at most two coordinates. Each output simply reads a state or input coordinate. Let the transfer be $M$. For integer $d\ge1$, $I_d\otimes M$ lies in the geometric Zariski closure of matrices $B+S$ with $\operatorname{rank} B\le s$ and at most $d2^{d-1}$ nonzeros in each row of $S$.

## Why it works

CHECKED. Use $d$ time copies per state. After every update apply $R=I+D$ where $De_i=e_{i+1}$ and $De_d=0$. The Krylov vectors $R^j e_1$, $0\le j<d$, have triangular leading coefficients one. Change just the last column in this basis to zero, producing $R_0^d=0$. For $Z=I_s\otimes R$ and $Z_0=I_s\otimes R_0$ the solutions $V,V_0$ obey
$$(I-Z(C\otimes I_d))(V-V_0)=(Z-Z_0)((C\otimes I_d)V_0+A\otimes I_d).$$
The left factor is invertible by triangularity and the right side has rank at most $s$. The nilpotent solution kills paths with $d$ state visits, leaving at most $2^{d-1}$ input leaves with $d$ time coordinates. The other transfer is lower triangular in time with diagonal $M$. Scale block $(i,j)$ by $t^{i-j}$ using invertible row and column factors and specialize the sum at zero.

## Limits

The two terms need not specialize separately. The rank cost per replica falls as $s/d$ but the support cost grows exponentially. An unrestricted dense readout would invalidate the row count. I did not verify the subsequent Fourier price comparison.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for spectral decay. A rank-one remainder can contain a nearly invariant excited vector. The degeneration provides no small singular-value bound.
- Matrix rigidity (2026-12-26) · ARGUED, open. A border rigidity lower bound for repeated blocks must beat both budgets at the same $d$.
