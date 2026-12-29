---
name: Reading an acceptance gap through a finite phase ambiguity
does: Encode a promised probability in one diagonal amplitude whose decision survives unknown root phases and conjugation.
use_when: A closure invariant returns an entry only up to finite phases and one cannot choose a canonical orientation.
kind: comparison
field: Quantum computation and knot invariants
status: proved
checked: CHECKED by Codex. Derived a standalone phase choice and a distance-to-sector error bound.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-bqp.html — §3, HP 4.4–6 and §§6–8, HP 2.56–58, 4.8–11
found: 2026-12-28
---

## Statement

PROVED in the paper's hardness setting via CITED block approximations and a real-part test on a $4k$-th power. CHECKED variant with an explicit phase independent of their compiler. Let $m\ge2$ be an integer, $P$ unitary, $v$ a unit vector and $\Pi$ an orthogonal projection. Write $p=\|\Pi Pv\|^2$, promised at most $1/3$ or at least $2/3$. With $\theta=\pi/(2m)$ use
$$L=I+(e^{2i\theta}-1)\Pi,\qquad z=\langle Pv,LPv\rangle=1-p+p e^{2i\theta}$$
(inner product linear in the second argument). If $w$ differs from $\xi z$ or $\xi\bar z$, $\xi^m=1$, by strictly less than $\sin(\theta)/3$, then $\Re(w^m)>0$ in the low case and $<0$ in the high case.

## Why it works

CHECKED. Rotate the chord by $-\theta$. Its real coordinate is $\cos\theta$ and its imaginary coordinate is $(2p-1)\sin\theta$. Distance to the separating line at angle $\theta$ is at least $\sin\theta/3$. The chord lies in the wedge $[0,2\theta]$ and the other zero rays of $\Re(z^m)$ are at least as far away. Indeed their nearest adjacent lines have angles $-\theta,3\theta$, and both endpoints are at distance at least $\sin\theta$ from each such line (for $m=2$ some lines coincide). The power removes the phase and taking the real part removes conjugation.

## Limits

Budget all errors **after** removing any known positive scale. Unitary block errors add by telescoping, counting the forward and reverse circuit. Unrestricted phases can make $p$ and $1-p$ indistinguishable. The paper uses fixed root orders $k\ge5$, $k\ne6$ for hardness. I did not verify density, gate synthesis or the precise implementation of its marking phase.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. The normalized diagonal entry of one prepared state misses excitations orthogonal to it. Even with a good phase reference it need not approximate the full partition function.
