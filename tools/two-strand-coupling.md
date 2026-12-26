---
name: Forgetting an inner condition through exactly two strands
does: A common annular configuration with only two traversing arcs couples conditioned exterior laws even for signed tests.
use_when: Matching two designated paths would leave the outer connectivity partition undetermined.
kind: local-to-global
field: Critical planar random-cluster models
status: proved
checked: Codex, checked the pairing, normalization and failure contribution by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/natural-occupation-measures-critical-square-lattice-fk-interfaces.pdf §§6–7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/build/sections/06-coupling.tex#L431
found: 2026-12-22
---

## Statement

**PROVED.** Take critical square FK with \(1\le q<4,\ p=\sqrt q/(1+\sqrt q)\) in an ambient law containing the full tile lattice inside a square or rounded whole-tile target rim of radius \(R\) and a fixed proportional collar outside. Put all wires and identifications beyond the collar. One common nonnegative integrable exterior weight there is allowed with positive finite mass. Each start is inside radius \(s,\ 1\le s\le R/C\), and is either the two endpoints of a tile side, two opposite-color sites at separation comparable to their start scale and within a constant times that scale of the center, or a concentric round tile disk. Condition each law on actual primal and dual paths from its respective sites or disk gaps to the target within the cut.

Except with probability \(C(s/R)^c\), the two samples can coincide on and outside a band between starts and target, with exactly two medial arcs crossing the band and both starts attached to the same transmitted regions. Constants depend on \(q\), collar and shape comparabilities. Thus for observables agreeing on success and with conditional \(L^p\) norms \(\le B\) for some \(p>1\), the expectation difference is at most \(2B[C(s/R)^c]^{1-1/p}\).

## Why it works

**PROVED.** On a good trial at radius \(l\), for **every** event \(E\) of central band data the joint sublaw of \(E\) and successful continuation dominates \(c_h\nu_l(E)\pi_2(l,R)\) with common positive mass \(\nu_l\) and two-arm probability \(\pi_2\). The conditioning denominator is at most \(C\pi_2(l,R)\). If the past gives extension probability \(h\) only on average over exteriors, subtract the landing error before integrating, using \(\mathbb E[(p_\xi-\epsilon)_+]\ge h-\epsilon\).

**CHECKED.** Interior completion must pair the only two remaining ends. All inner loop factors then cancel in the conditional law outside. Four ends would allow two different closures. With at least \(k/2\) predictable joint opportunities except on probability \(Ce^{-ck}\), overlap \(\eta\) per attempt gives failure \(\le Ce^{-ck}+(1-\eta)^{\lfloor k/2\rfloor}\) for \(k\) proportional to \(\log(R/s)\). Hölder gives the signed-test claim.

## Limits

I did not verify the band geometry, landing estimates or trial-frequency proof. The measure used for coupling is positive. A signed observable is evaluated afterwards. The error is absolute unless there is a separate lower bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct transfer.** A collar with a unique invariant fusion channel would be the analogue. Four fundamental SU(2) legs already have two singlet couplings from pairing two spins into spin zero or one. Merely specifying neutral total charge fails this test.
- **ARGUED · Natural length of self-avoiding walk (2026-12-22), untested.** Look for a common two-leg annulus under conditioning on a distant endpoint. Check whether the global walk constraint leaves an extra exterior pairing choice.
