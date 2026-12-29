---
name: Virial shifts before deleting a close pair
does: Turn a lower bound for a smaller cluster into a closest-pair obstruction at a stationary point.
use_when: Deleting a vertex loses too much binding energy and a scaling identity is available.
kind: comparison
field: Many-body optimization
status: proved
checked: CHECKED by Codex by rescaling squared distances and projecting both endpoint equations.
source: https://doi.org/10.5281/zenodo.25652240 §5.2, equations (5.3)–(5.6), p. 21 | https://doi.org/10.5281/zenodo.25652619 §3.3, equations (3.7)–(3.8)
found: 2026-12-26
---

## Statement

**PROVED** for Lennard-Jones clusters. For a collision-free stationary configuration of $n\ge3$ particles with pair energy $V(q)=q^{-6}-2q^{-3}$ in squared distance $q$, set $v(q)=q^{-6}-q^{-3}$, $V_s=V+s v$, $s\ge0$. Let $L_j$ bound every $j$-particle energy below. For a closest pair $0,1$ put $d=q_{01},a_k=q_{0k},b_k=q_{1k}$, and
\[
B(a,b)=V_s(a)+w\,\frac{a+d-b}{2a}v(a),\quad c_s=\frac{(2+s)^2}{4(1+s)},\qquad w\in\mathbb R.
\]
Then both expressions below bound $E$ from below.
\[
c_sL_{n-1}+V_s(d)+w v(d)+\sum_{k>1} B(a_k,b_k),
\quad
c_sL_{n-2}+V_s(d)+2w v(d)+\sum_{k>1}[B(a_k,b_k)+B(b_k,a_k)] .
\]

## Why it works

**CHECKED.** Dilation stationarity gives $\sum v=0$, and $V_s(q)=c_sV(\lambda q)$ for $\lambda^{-3}=2(1+s)/(2+s)$. Delete one or both endpoints after shifting the whole energy. Project stationary forces onto the bond, multiply by $w$, and add the zero identities on the retained stars. Now minimize one arm or one symmetric pair under $a,b\ge d$ and the triangle inequalities on square roots.

**PROVED** variant in the [Morse paper](https://doi.org/10.5281/zenodo.25652619) §3.3. Replace the pair by one point at fractions $3/10$ and $7/10$ in turn, contract by $23/24$, average the two smaller-cluster floors, then compare the shifted background radially. The blended squared distance is $(1-t)a+tb-t(1-t)d$.

## Limits

Requires subcluster bounds for all configurations. For other potentials verify a dilation minorant including the error times the number of background edges. I did not check the source interval partitions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct deletion inequality for normalized gauge integrals. A candidate replacement would need a Jacobian-correct identity and cancellation of the background error between volumes. Untested.
