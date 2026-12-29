---
name: Excluding a mass atom by averaging boosts
does: Turns a Euclidean power gain uniform under small rotations into exclusion of an entire positive mass shell.
use_when: A rest-frame zero could hide a particle from local probes.
kind: decay-and-gaps
field: Relativistic spectral theory
status: proved
checked: Codex checked the exponent loss, Jacobian and propagation of the zero by hand. Reconstruction is an input.
source: https://doi.org/10.5281/zenodo.25646260 §§2–3, pp. 2–4, especially (3.1)–(3.3)
found: 2026-12-27
---

## Statement

**PROVED** (paper, two spatial dimensions). Let a positive-energy Poincaré representation have energy \(H\), momentum \(P\), mass \(M=\sqrt{H^2-|P|^2}\). Fix \(b>0\). On an invariant subspace suppose a total set of vectors \(v\) has boost orbits \(V_e(s)=U_e(s)v\), in each unit direction \(e\), holomorphic on a strip about the real axis and uniformly bounded on a smaller strip, with widths and bounds allowed to depend on \(v\). Suppose for small \(|y|\), uniformly in \(e,y\),
\[
\langle V_e(iy),e^{-tH}V_e(iy)\rangle\le C_v e^{-bt}t^{-2}\quad(t\ge1).
\]
Then \(1_{\{b\}}(M)=0\) there. For each such vector and \(0<\epsilon<1\), on some fixed momentum ball about zero the squared norm in the band \([b,b+\delta]\) is \(O_{v,\epsilon}(\delta^{1-\epsilon})\), \(0<\delta<1\).

## Why it works

**PROVED** (Ising input, §2). For centered even spin words at zero field, current switching forces one cross pair. Each remainder is odd, forcing a second with fresh endpoints. Dominate the other pairs internally or across the cut. Strictly time-ordered compact supports permit a common majorant under small rotations. Each crossing supplies \(O(e^{-mt}/t)\), hence \(b=2m\). **CITED** scaling, gap and reconstruction.

**CHECKED** Put \(Q_r=1_{[b,b+r^2]}(M)1_{\{|P|<r\}}\). The energy there is at most \(b+(1+1/(2b))r^2\). At \(t=r^{-2}\) this gives \(\|Q_r V_e(iy)\|\lesssim r^2\). Apply harmonic measure in a half-disc to scalar pairings. Near its diameter the weight of the diameter exceeds \(1-\epsilon/2\), giving a bound \(O(r^{2-\epsilon})\) on a fixed small real interval. Integrate the square over the rapidity disc. At rest the momentum derivative in rapidity is \(MI\), so for every sufficiently small initial momentum the hit set has area at least \(cr^2\), uniformly in the band. Division gives \(O(r^{2-2\epsilon})\). For the atom this gives an exact zero on a fixed ball. Project to half the ball, continue the zero along each real boost orbit, and use a countable cover of the shell.

## Limits

**CHECKED** In \(d\) spatial dimensions the same count needs decay \(t^{-p}\) with \(2p>d\). The momentum volume costs \(r^d\). The Jacobian degenerates at mass zero. No exclusion of continuous threshold spectrum follows. I did not verify the cited field construction.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), failed as a gap entrance. At \(b=0\) the rest Jacobian already fails. After a gap, a channel with \(p>3/2\) could exclude a proposed glueball atom if the estimate covers a total set. A bound only on one scalar cannot do that.
