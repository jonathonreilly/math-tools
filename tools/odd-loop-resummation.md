---
name: Resumming unmarked hops in a flux comparison
does: Bound the change in free energy under a half flux by counting only winding parity defects.
use_when: Local odd sectors cost energy but the rest of a hopping expansion may be dense or signed.
kind: decay-and-gaps
field: Many-body theory
status: proved
checked: CHECKED by Codex by applying trace Hölder interval by interval and recounting the winding tail
source: https://mathpreprints.org/MVDFT.VZSZH/ v2 §11 Theorem 11.1 pp. 39–41
found: 2026-12-26
---

## Statement

**PROVED.** On a nearest-neighbor \(d\)-dimensional periodic cube of side \(L\ge3\), use fermionic cells of finite Fock dimension \(D\ge2\). Let
\(H(\theta)=\sum h_x+t\sum_b K_b(\theta)\), \(t>0\), with self-adjoint number-conserving cell Hamiltonians. On every odd cell sector require \(h_x\ge\inf\mathrm{spec}(h_x)+g,\ g>0\). Each bond term moves one electron (sum of creation-annihilation products plus adjoint), with opposing phases \(e^{\pm i\theta/L}\) in direction one, and norm bounded by \(\kappa\) for every flux. Set \(r=8d\kappa t/g\le1/2\). For inverse temperature \(\beta\ge2\log(D)/g\), including the ground-state limit, total free energy satisfies
\[
 |F(\theta+\pi)-F(\theta)|\le(g/d)L^{d-1}r^L .
\]

## Why it works

**CHECKED.** Put the flux on a cut. In Duhamel time each hop flips exactly two parities. Odd time intervals join hops in loops. Expand the sign change as a sum over marked subsets of odd-winding loops, coefficient \((-2)^{|S|}\). Resum all unmarked hops between marked events, deleting only bonds touching currently marked odd cells \(O\). The resulting Hamiltonian \(H_O\) decouples these cells. Restoring the deleted bonds has zero mean in its Gibbs state by parity, so the Gibbs variational principle gives \(Z_O\le Z\).

For an interval of length \(u\), Schatten exponent \(\beta/u\) charges \((\mathrm{Tr}\,P_Oe^{-\beta H_O})^{u/\beta}\le Z^{u/\beta}e^{-gu|O|/2}\), since \(D e^{-\beta g}\le e^{-\beta g/2}\). These powers consume just one \(Z\). Root a loop at a cut hop. Each further hop costs \(2(2d)\kappa t\int_0^\infty e^{-gu/2}du=r\). Closing has two directions and fixed length. The marked-loop exponential has exponent at most \(4\beta L^{d-1}\kappa t\sum_{n\ge L} r^{n-1}\). Reverse the comparison by \(2\pi\) periodicity.

## Limits

No sign assumption on unmarked histories. Neither order nor a lower barrier follows. I did not check the particular Hubbard cell spectrum or the separate Meissner proof.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a standalone test.** A center twist selects odd winding and misses arbitrary neutral multiplicity. Even at zero twist cost an independent neutral factor survives. For a defect estimate first check whether a coarse odd-sector cost beats path entropy uniformly. Establishing this for Wilson blocks is open.
- Flux periodicity in repulsive Hubbard systems (2026-12-26) — **ARGUED, untested.** Look for a blocking with a separated odd sector. Without one the theorem has no small parameter.
