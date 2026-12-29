---
name: "Merging classical records by normalized outputs"
does: "Replace an arbitrarily large classical label by a bounded register while preserving decoded test states within tolerance."
use_when: "One encoder and decoder only have to work on a fixed finite experiment."
kind: bound
field: "Quantum compression"
status: proved
checked: "CHECKED by Codex. Recomputed the packing exponent and weighted error for rare labels."
source: "https://hexagonmath.org/2612.07306v1 § Compression with classical and quantum memory, finite classical register lemma"
found: 2026-12-28
---

## Statement

**PROVED.** Given \(k\ge1\) normal states on a von Neumann algebra and a channel encoder and decoder through the predual of \(\bigoplus_{\ell=1}^N M_{d_\ell}\), \(1\le d_\ell\le m\), fix \(\eta>0\). A new pair of channels through at most
\(L=\lceil(1+4k/\eta)^{km^2}\rceil\)
blocks of size \(m\), or a single \(mL\) register, changes each decoded output by at most \(\eta\) in predual norm.

## Why it works

**CHECKED.** Pad blocks isometrically and decode unused space to a fixed state. For subnormalized encoded outputs \(\sigma_{i\ell}\) set \(w_\ell=k^{-1}\sum_i\mathrm{Tr}\,\sigma_{i\ell}\). The positive-weight tuples \((\sigma_{i\ell}/w_\ell)_i\) have max trace norm at most \(k\). Pack radius \(\eta/4\) open balls about a maximal \(\eta/2\)-separated set in real dimension \(km^2\). Volume gives \(L\), and nearest-center classes have diameter at most \(\eta\). Sum outputs within each class and decode with the mixture of its old decoders weighted by relative \(w_\ell\). The normalized class mean is within \(\eta\) of each member. Contractivity bounds total error by \(\eta\sum w_\ell=\eta\). Assign zero-weight labels arbitrarily. Block pinching implements the single-register version.

## Limits

No lower bound on record probabilities. The label count in the exponent is the number of test states. Uniform error over all inputs or a reference system is not implied. No check of subsequent ultraproduct arguments.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Refining a cut into a growing list of boundary states makes this bound grow, and truncation to fixed tests can miss multiplicities.
