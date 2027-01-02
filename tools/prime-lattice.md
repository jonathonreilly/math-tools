---
name: Tuning a dual lattice sum by a prime-index sublattice
does: Obtain a symplectically integral lattice of prescribed prime covolume with controlled dual sum for a nonradial kernel.
use_when: A scalar lattice dilation quantizes allowed rates too coarsely.
kind: construction
field: Geometry of numbers and quantum codes
status: proved
checked: I checked the line count and scaling. The base Siegel mean formula is cited.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental VI.B, PDF pp. 29–30, Lemmas 5–6 and Proposition 6
found: 2026-12-26
---

## Statement

**PROVED using a CITED mean formula.** Use the standard symplectic form on \(\mathbb R^{2N}\), \(N\ge1\), and dual \(\Lambda^\perp=\{x:\omega(x,\Lambda)\subseteq\mathbb Z\}\). Write \(S_f(\Lambda)=\sum_{0\ne x\in\Lambda} f(x)\) for nonnegative measurable integrable \(f\). Draw a symplectic self-dual lattice \(\Lambda_0\) with invariant probability and a uniform index-\(m\) sublattice \(\Lambda'\), \(m\) prime. Then \(\Lambda'\subseteq\Lambda'^\perp\), its covolume is \(m\), and
\[
 \mathbb E S_f(\Lambda'^\perp)=m\int f .
\]
In particular at least one choice is at most this mean.

## Why it works

**CHECKED.** The primal sublattice contains \(m\Lambda_0\). Its dual modulo \(\Lambda_0\) is a uniform line in \(m^{-1}\Lambda_0/\Lambda_0\cong\mathbb F_m^{2N}\), by duality. Each nonzero residue has inclusion probability \(q=(m-1)/(m^{2N}-1)\). The conditional mean is \((1-q)S_f(\Lambda_0)+qS_{f(\cdot/m)}(\Lambda_0)\). The **CITED** symplectic Siegel average of each sum is its integral. Scaling gives \(1-q+qm^{2N}=m\).

## Limits

**ARGUED.** Existence for one kernel gives no simultaneous guarantee over a family without another cost. For rates \(R>0\), choosing a prime between \(2^{NR}\) and \(2^{NR+1}\) costs at most \(1/N\) bits in rate. No efficient search or uniform energy bound follows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. The Wilson lattice has prescribed geometry and group-valued links. Averaging over Euclidean lattices would change the observable.
