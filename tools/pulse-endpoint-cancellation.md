---
name: Finite pulses as distributed forces
does: Replace a channel-dependent momentum shift and two endpoint impulses by a regular force and scalar action.
use_when: A perturbative pulse propagator carries different left and right momentum boosts.
kind: comparison
field: Semiclassical atom interferometry
status: conditional
checked: CHECKED here by Legendre transformation and endpoint integrals, correcting the switching terms in (44b).
source: https://arxiv.org/pdf/2612.39917 §II A, (29), (35), (42)–(44), pp. 10–11 and Appendix B (B55), (B79)–(B80)
found: 2026-12-26
---

## Statement

**PROVED in the effective model, with a correction below.** Take one nonrotating channel on \([a,b]\), mass \(m>0\), fixed wave vector \(k\), and \(A(t)=\int_a^t\Omega(s)\,ds,\ A=A(b)\) for continuous drive \(\Omega\). Set
\[
 R_C=\cos(A/2-A(t))/\cos(A/2),\quad
 R_S=-\sin(A/2-A(t))/\sin(A/2).
\]
Use only the function whose denominator is nonzero for the selected channel. In order \(gg,eg,ge,ee\) (initial state first), choose \(r=-R_C,-R_S,R_S,R_C\), respectively. Let \(F=\hbar k r/(2m)\), \(E=\hbar^2|k|^2/(8m)\). Assume the channel Hamiltonian
\[
 H=p^2/(2m)+V(x,t)+F\cdot p+E+\hbar\dot r\phi(t)/2
 -m[F(b)\delta_b-F(a)\delta_a]\cdot x
\]
with full endpoint weights and smooth paths. Its action equals that from
\[
 L=m|\dot x|^2/2-V+m\dot F\cdot x+E(r^2-1)-\hbar\dot r\phi(t)/2 .
\]
Concatenate nonoverlapping pulses and use free evolution elsewhere.

## Why it works

**CHECKED.** Substitute \(p=m(\dot x-F)\). The mixed term integrates to \(-m[F\cdot x]_a^b+m\int\dot F\cdot x\), exactly cancelling the two impulses. The scalar is \(m|F|^2/2-\widetilde C\) as in (B80). For switching channels (35c) therefore requires \(\dot R_S\) in the laser phase term. The printed (44b) uses \(\dot R_C\) there. For a constant phase the former integrates to 2 and the latter to 0 when both exist. I checked the PDF glyphs on both pages.

## Limits

**ARGUED.** The action identity is exact given the Hamiltonian. The latter is a first-order pulse-duration approximation. At a vanishing channel amplitude division fails. No verification of the quantum truncation, rotation terms or downstream phase predictions.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Adjacent slabs would need compatible boundary phases. Test a periodic chain with nontrivial net holonomy before discarding any endpoint terms.
