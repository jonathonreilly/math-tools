---
name: Removing the occupied component of a difference insertion
does: Turn an outer covariance into a positive average of moment losses on vertex-deleted graphs.
use_when: Two ferromagnetic replicas supply a signed insertion and the interior observables use only their average.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex for the deletion weights, diagonal term and cubic loss inequality.
source: https://doi.org/10.5281/zenodo.25645086 §3.1, p. 4, (3.3).
found: 2026-12-28
---

## Statement

**PROVED.** On a finite graph with fixed plus ghost \(g\), counting partition sum \(Z_G\) and weight \(\exp\sum J_{xy}\sigma_x\sigma_y\) with \(J\ge0\), take two independent copies. Put \(q=(\sigma-\sigma')/\sqrt 2,\ a=(\sigma+\sigma')/2\). For \(x,y\ne g\) and any function \(F(a)\),
\[
 E[q_xq_y F(a)]=\sum_{A\supseteq\{x,y\},\,g\notin A} w_{xy}(A)\,E^{\otimes 2}_{G-A}F(a),
\quad
 w_{xy}(A)=2^{|A|+1}(Z_{G-A}/Z_G)^2
 \sum_n\prod_{e\in E(A)}(2J_e)^{n_e}/n_e!.
\]
Set deleted entries to zero. Sum nonnegative integer multiplicities on induced edges with odd set \(\{x\}\triangle\{y\}\) and connected positive support spanning \(A\).

Use nonnegative linear tests \(f_-,f_+\) and three nonnegative unit-mass tests indexed by \(i,j,k\), all on free sites. Write \(a_i=a(f_i),\ h_i=E\sigma(f_i)\), and \(D(F)=-\operatorname{Cov}(q(f_-)q(f_+),F(a))\). Then
\[
 D(a_i)\ge0,\qquad D(a_i a_j a_k)\ge
 \tfrac12 h_k D(a_i a_j)-\tfrac14 h_k(h_i D(a_j)+h_j D(a_i)).
\]

## Why it works

**CHECKED.** Each vertex is either an agreement sign or a disagreement sign. The two-copy energy has coupling \(2J\) on each color and zero across colors. Expand only the disagreement interactions. Summing signs forces the specified parity in the component of \(x\), which contains \(y\). At \(x=y\) the isolated vertex contributes too. The two insertions supply 2 and the signs give \(2^{|A|}\). Edges leaving the component have zero occupation or zero interaction. Summing the exterior gives two unrestricted copies.

Taking \(F=1\) identifies the total mass. Thus \(D\) integrates the raw moment loss \(\Delta\) against the smeared weights. **CITED** Griffiths inequalities give nonnegative raw moments and losses, using the ghost for odd parity. Put \(C_{ij}=E\sigma(f_i)\sigma(f_j)\). Twice the second moment of \(a\) is \(C_{ij}+h_i h_j\), four times its third moment is the raw spin triple plus \(\sum_{\rm cyc}C_{ij}h_k\). Keep \(\Delta(C_{ij}h_k)\ge h_k\Delta C_{ij}\) and use \(\Delta(h_i h_j)\le h_i\Delta h_j+h_j\Delta h_i\).

## Limits

Only the deletion formula holds for arbitrary \(F\). General decreasing or centered observables need their own signs. No check here of the scattering limits.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, failed for the literal two-copy split. Independent continuous links have no binary partition into equal and opposite values. A center-bit variant would first need nonnegative conditional couplings. Test a single negative plaquette trace with the remaining representatives held fixed.
