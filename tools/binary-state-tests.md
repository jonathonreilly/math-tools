---
name: "Two state tests by modular mixing"
does: "Encode finitely many fixed-state conditions into two on a larger algebra."
use_when: "A channel must preserve many noncommuting states and the number of test states is the bottleneck."
kind: rigidity
field: "Operator algebras and quantum statistics"
status: proved
checked: "CHECKED by Codex. Verified normalization, block separation, matrix-unit recovery and the padding identity."
source: "https://hexagonmath.org/2612.07306v1 §§ Minimal experiments and the binary coding, Classes with the exponent one half, rigidity theorem and padding corollary"
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\rho_1,\ldots,\rho_k\) be normal states of a von Neumann algebra \(M\), \(k\ge2\), and \(\varphi\) their average. In \(M_k\) let \(P_{ij}=1/k\) for all entries and \(\tau=e^{kP}/(e^k+k-1)\). Form states on \(M_k\bar\otimes M\)
\[
 D=\tau\otimes\varphi,\qquad B=\frac{\sum_{j=1}^k\tau^{1/2}e_{jj}\tau^{1/2}\otimes(2kj\varphi+\rho_j)}{k(k+1)+1}.
\]
A channel on the predual (adjoint normal unital completely positive) fixing \(D,B\) fixes every \(\tau\otimes\rho_j\).

For matrix states, append \(\rho_{k+1}=\varphi\) and remake **both** tests and \(\tau\) with \(k+1\) in place of \(k\). For some finite \(C_{k+1}\) independent of the matrix size, a channel moving each padded test by at most \(\delta\) in trace norm moves each padded target by at most \(C_{k+1}\sqrt\delta\).

## Why it works

**CHECKED** in matrices. The diagonal of \(\tau\) is \(1/k\), giving the stated trace. Restrict to the support of \(D\), which is preserved on states there by domination. Cesàro average the adjoint to the fixed algebra (faithfulness turns the Schwarz inequalities for fixed points into equalities). **CITED** modular invariance of a state-preserving conditional expectation. Its range contains \(D^{-1/2}(k(k+1)+1)BD^{-1/2}\) by self-adjointness for the symmetric \(D\)-weighted pairing. This is block diagonal with spectra in disjoint intervals \([2kj,2kj+k]\) because \(\rho_j\le k\varphi\). Thus it contains all diagonal label projections. Sandwich their modular derivatives between distinct projections. Every off-diagonal entry of \(\log\tau\) is 1, producing every matrix unit. Bimodularity now makes the expectation \(1\otimes F\) as a map. Test \(B\) against \(\tau^{-1/2}e_{jj}\tau^{-1/2}\) on the first factor and subtract the preserved average. For padding the mean stays unchanged, giving a label commuting with the mean as needed by the paper's quantitative estimate.

## Limits

I did not rebuild the quantitative Fourier iteration, constants, or general standard-form proof. No uniformity in \(k\). Letting \(\tau\) approach \(P\) at fixed \(k\) makes the two tests coalesce, allowing a replacement channel to pass approximately while losing individual states.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** A shortcut from a few probes to full-field mixing fails. A channel can fix all tested states exactly while acting as the identity on a further unobserved factor. The test concerns preservation, with no strict contraction.
