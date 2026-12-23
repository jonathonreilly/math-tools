---
name: Recovery of the relative Pinsker factor
does: Identify exactly which zero-entropy events pass unchanged through independent observation noise.
use_when: Weak local measurements may still reveal a macroscopic phase after the volume limit.
kind: rigidity
field: Ergodic theory
status: proved
checked: CHECKED by Codex — checked the packing inequality and the signed-measure inversion, including measurability.
source: https://hexagonmath.org/2612.05708v1 — §3, independent observation theorem and §4, weak-signal limit
found: 2026-12-22
---

## Statement

PROVED. Let $(J,X)$ be stationary under lattice translations on $\mathbb Z^d$ with standard Borel variables. Given the full pair, draw reports independently by the same single-site kernel $K(X_i,dy)$. Let $\Pi(X|J)$ consist of events measurable in $(J,X)$ whose translated indicators have conditional Shannon entropy per site zero on growing cubes given all of $J$, modulo null sets. Then
$$\Pi(Y|J)=\Pi(X|J)\cap\sigma(J,Y).$$
If $\mu\mapsto\mu K^{\otimes A}$ is injective on probability laws for every finite block $A$, the intersection equals $\Pi(X|J)$. Gaussian additive noise at any positive gain qualifies.

## Why it works

Pack disjoint translates of $A$ with positive density. Given $(J,X)$ their reports are independent, so the sum of the mutual informations between each report block and its translated indicator is bounded by the entropy of the whole indicator block. Zero rate forces each term to vanish. Exhaustion makes a report event of zero rate input-measurable.

For a zero-rate input indicator $U$, conditionally replicate its entire orbit given $(J,Y)$. Averages converge to $V=E[U|J,Y]$. Finite replica lists have zero rate, and binary entropy continuity passes this to level events of the limit. Thus $V$ is input-measurable too. CHECKED. This last fact permits sending $E[(U-V)1_{X_A\in dx}|J]$ through the channel. The result vanishes by projection. Injectivity applies by normalizing the equal masses of the Jordan parts. Exhaust blocks to get $U=V$.

## Limits

Exact recovery from the infinite report field gives no finite-window rate. I did not check the subsequent free-box spin-glass limit.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct gap use. A repeated random sign is recoverable at every positive gain even though the channel can be arbitrarily noisy. This kills a finite-size mixing inference. The spin-glass pure-state problem is a natural use of the factor test.
