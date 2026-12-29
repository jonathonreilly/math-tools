---
name: Finding a dense interval with global finer-scale control
does: A single dense dyadic interval gives a macroscopic witness with an improved counting exponent valid everywhere below it.
use_when: An induction needs both a lower count and a Frostman upper bound but no uniform regularity was given.
kind: multiscale
field: Fractal harmonic analysis
status: proved
checked: CHECKED by Codex via a penalized maximum giving an explicit scale floor. Full wave-packet induction not audited.
source: https://arxiv.org/pdf/2612.41328 §4, Lemma 4.2 pp. 14–15 and application (4.36)–(4.37) p. 24
found: 2026-12-26
---

## Statement

PROVED (counting version). Let \(S=2^m,\ m\ge1\), and mark some dyadic cells of length \(1/S\) in \([0,1)\). Write \(N(I)\) for their count in a dyadic interval. Suppose \(N(I_*)\ge(S|I_*|)^d\) with \(|I_*|\ge S^{-1+c}\), \(0<c,d\le1\). For \(\eta>0\) there is a dyadic \(I_0\) of length \(\rho\), and \(d_0\ge d\), with
\[
 N(I_0)=(S\rho)^{d_0},\qquad
 N(J)\le (S\rho)^\eta(S|J|)^{d_0}\quad(1/S\le |J|\le \rho)
\]
over **all** dyadic \(J\) in the domain. One can take \(\rho\ge S^{-1+c\exp(-(1-d)/\eta)}\) (CHECKED refinement).

## Why it works

PROVED. The paper repeatedly maximizes the exponent. Each violation increases it by more than \(\eta\) while the trivial occupancy bound keeps the new scale away from the mesh.

CHECKED. Instead put \(s_I=\log(S|I|)>0\), \(D_I=\log N(I)/s_I\) on occupied intervals no larger than \(I_*\) in length, anywhere in the domain. Maximize \(D_I+\eta\log(s_I/s_{I_*})\). Comparison with \(I_*\) gives \(d_0=D_{I_0}\ge d\), and \(d_0\le1\) gives the scale floor. Comparison with \(J\) gives
\[
 \log N(J)-d_0s_J\le\eta s_J\log(s_{I_0}/s_J)\le\eta s_{I_0}/e .
\]
Empty intervals and single cells need no comparison.

## Limits

The interval may move. The upper bound has a power loss. Lower counts on every active interval require a separate uniformization (Lemma 4.4). The downstream proof branches at scales \(a',b'\) with \(a'b'=S^{-1}a\), so the cost \(Sb'=a/a'\) telescopes before the stopping scale.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no standalone use. Counting scales of large defects would require a lower density hypothesis absent from mere failure at one scale. A single exceptional scale, or an unabsorbed power of the cutoff, kills this use.
- Fourier restriction for fractal directions (2026-12-26) — ARGUED open beyond this setting. Test whether a higher-dimensional induction tolerates moving the dense cap and the power loss before attempting packet estimates.
