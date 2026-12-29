---
name: A long unprojected interval detects a ground-energy mismatch
does: Disprove a uniform insertion comparison even when every complementary spectral band decays.
use_when: Two transfers use one reference normalization and the estimate charges only projected durations.
kind: counterexample
field: Transfer operators
status: proved
checked: Codex checked the limiting obstruction and finite-duration repair by hand. Static spin lower bound not independently replayed.
source: https://zenodo.org/records/25653821/files/02_SU2_on_Anisotropic_Lattices.pdf?download=1 (Paper II pp. 72–75, equation (D1))
found: 2026-12-26
---

## Statement

PROVED mechanism. Let \(T_h,T_1\) be positive self-adjoint contractions with \(\|T_h\|=\lambda_h<1\), \(T_1\Phi_1=\Phi_1\), and unit vectors \(\Phi_i\). For bounded self-adjoint insertions \(B_i\) write \(V_i=B_iT_iB_i\) and \(a_i(t)=\langle V_i\Phi_i,T_i^t V_i\Phi_i\rangle\). For every integer \(t\ge1\),
\[
 a_1(t)-a_h(t)\ge |\langle\Phi_1,V_1\Phi_1\rangle|^2-\lambda_h^t\|V_h\Phi_h\|^2 .
\]
In particular if the overlap is at least \(cK^2\) in absolute value, no estimate \(o(K^4)\) uniform in all \(t\) is possible along such a family with fixed \(c>0,K>0\) per instance (allowing \(K\) to vary along the family).

## Why it works

CHECKED. Drop the positive part off the reference ground vector and bound the other power by its norm. For a top projection \(P_h\) split \(T_h^t=\lambda_h^tP_h+(1-P_h)T_h^t(1-P_h)\). Replacing just the scalar by one costs at most \(\min(1,t(1-\lambda_h))\) in operator norm.

PROVED source application. With one antiperiodic seam the transfer at fixed width has strictly smaller top eigenvalue by comparing absolute monomial matrix entries with the periodic transfer. At trivial field choose \(B=e^{KC/2}-1\) for a normalized plaquette \(C\). A perfect matching in the temporal spin expansion gives a positive nearest-neighbor expectation bounded below at fixed coupling. Four independent links leave a nonzero term of order \(K^2\) in the overlap.

## Limits

ARGUED. The necessary waiting time may exceed the actual time period. A separately normalized spectrum at each field removes this obstruction but changes the partition-function comparison.

## Tried on

- Yang–Mills (2026-12-26). PROVED failure of the unrestricted static estimate in Paper II. ARGUED. For matched boxes check the sum of all unprojected durations times the corresponding ground-energy losses before using complementary decay. A nonvanishing sum kills that error budget, without refuting the physical gap. Worth testing.
