---
name: A commutator bound from the mean square of one reveal
does: Lift a bounded function of partial observations to a positive operator with small commutators against local diagonal actions.
use_when: An individual reveal can change the function by one but its conditional root mean square is uniformly small.
kind: bound
field: Quantum information
status: proved
checked: Codex checked the two-dimensional spectral calculation and arbitrary reference weights by hand
source: Note 000081 [§5.3, equation (5.5) and Lemma 5.5(b), pp. 12–13](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000081-quantum-secure-merkle-puzzles/quantum-secure-merkle-puzzles.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for a uniform reference and a particular potential. **CHECKED** for arbitrary finite reference probabilities. At each site with finite basis $(e_x)$ take $\phi=\sum_x\sqrt{\mu(x)}e_x$, $P=\phi\phi^*$, $Q=I-P$. Use effects $E_\bot=P$ and $E_x=Qe_xe_x^*Q$. They sum to $I$. For any $w$ in $[0,1]$ on configurations with a blank symbol allowed, put
$$W=\sum_D w(D)\bigotimes_i E^{(i)}_{D_i}.$$
Then $0\le W\le I$. Fix site $i$. For every assignment $D$ on the other sites let $d_D(x)=w(D,\bot)-w(D,x)$. If $\sum_x\mu_i(x)d_D(x)^2\le a^2$ for every $D$, then
$$\|[W,U_i]\|\le2a$$
for every diagonal contraction at that site. More precisely $2a$ may be replaced by $\max_D\sqrt{4\mathbb E d_D^2-3(\mathbb E d_D)^2}$.

## Why it works

For fixed other outcomes the local matrix is $w(D,\bot)I-Q\Lambda Q$, $\Lambda=\operatorname{diag}d_D$. Since $\Lambda$ commutes with $U_i$, only $B=\Lambda-Q\Lambda Q$ matters. In the span of $\phi$ and the normalized orthogonal part of $\Lambda\phi$ this has matrix
$$\begin{pmatrix}m&b\\ b&0\end{pmatrix},\qquad m=\mathbb E d_D,\quad b^2=\mathbb E d_D^2-m^2.$$
It vanishes on the complement. Subtract $(m/2)I$ before estimating the commutator to get $\sqrt{m^2+4b^2}$. This works also when $b=0$.

**CHECKED.** The norm of the assembled operator is at most the largest conditional norm. With $A_D$ the other-site product effects, compress the direct sum of the conditional operators by the isometry $v\mapsto((I\otimes A_D^{1/2})v)_D$. No triangle loss in the number of partial assignments occurs.

## Limits

A small mean square averaged over all $D$ is insufficient. Summing local commutators over a large support can lose the support size. This estimate controls a commutator, with no coercivity implication. No check of the entire source proof.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open as a test for slow observables.** On one link take the constant vector in $L^2$ of Haar probability and a finite partition for the observation. For bounded multiplication, the same local calculation uses the diagonal step function and the projections onto the partition cells in place of basis projections. A four-link product of contractions costs at most $8a$ by telescoping. First test the electric convolution part, which is not diagonal here, and the vacuum variance of $W$. A small commutator with no nonvacuum variance gives no spectral obstruction. This estimate alone is group blind.
