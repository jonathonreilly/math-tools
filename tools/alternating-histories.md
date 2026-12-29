---
name: Monotonicity in even length from alternating bond histories
does: Converts a real factorization of intercolumn couplings into finite-torus energy bounds valid on every larger even length.
use_when: A trial state has the wrong parameter for a cheap energy computation but the auxiliary interaction has a positive coupling matrix.
kind: comparison
field: Quantum spin systems
status: proved
checked: Codex checked Trotter ordering, alternating indices and the variational direction by hand.
source: https://doi.org/10.5281/zenodo.25647056 §§3.4–3.5, Lemmas 4–6, pp. 10–11.
found: 2026-12-26
---

## Statement

PROVED (column form). On an even periodic ring of \(\ell\ge2\) identical finite-dimensional columns let
\[
 H_\ell=\sum_x A_x-\sum_{x,\alpha}C_{\alpha,x} C_{\alpha,x+1}
\]
be self-adjoint with a common real symmetric \(A\) and fixed finite list of real matrices \(C_\alpha\) (not necessarily symmetric) acting in each column. Count both bonds for \(\ell=2\). For even \(L\ge\ell,\ \beta>0\),
\[
 (\operatorname{Tr} e^{-\beta H_L})^{1/L}\le
 (\operatorname{Tr} e^{-\beta H_\ell})^{1/\ell},\qquad
 E_0(H_L)/L\ge E_0(H_\ell)/\ell .
\]
Every normalized state on the large system therefore satisfies the same lower energy bound, including a ground state for different couplings.

## Why it works

CHECKED. Use \(M\) time steps of size \(h=\beta/M\), on-site exponentials followed by odd then even bond factors \(1+h\sum C_\alpha\otimes C_\alpha\). This first-order product converges for fixed size. A bond history picks one label per step, including \(C_0=I\). Put
\[
 K(u,v)=h^{(|u|+|v|)/2}\operatorname{tr}\prod_{j=1}^M(e^{-hA}C_{u_j}C_{v_j}),
\]
with \(|u|\) counting nonzero labels. Each column reads odd before even. Around the ring the shared indices alternate, giving \(\operatorname{tr}(KK^T)^{\ell/2}=\sum s_i(K)^\ell\). Apply norm monotonicity before taking \(M\to\infty\), then take negative log divided by \(\beta\) and send \(\beta\to\infty\).

## Limits

No divisibility required. Odd cycles and a complex factorization without the adjoint pairing are outside the proof. The source factors the transverse coupling with symbol \(1+2j\cos k\) for \(|j|\le1/2\). I did not replay numerical energy certificates.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed as a standalone bound. For a transfer representation it gives the lower sign of the doubling defect. Two equal nonzero singular values give \(\log 2\) for one doubling, already too large. A small auxiliary-box energy error per site would still pay the volume.
- Square-lattice spin-1/2 XXZ order near isotropy (2026-12-26) — PROVED use of auxiliary couplings to constrain correlations, open for the missing interval by these certificates.
