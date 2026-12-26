---
name: Uniform column-sum inverse from two different norms
does: Control the absolute column norm of a resolvent using a Hilbert contraction and small tail columns.
use_when: A few low columns defeat an absolute Neumann series but cancellations still contract a weighted square norm.
kind: bound
field: Operator theory and lattice transfers
status: proved
checked: Codex derived an explicit finite-dimensional bound independent of section size. The source strip symbol and higher derivative estimates were not independently proved.
source: 237.13 inverse for the coefficient equations https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/higher-jets.tex#L108-L152
found: 2026-12-22
---

## Statement

**PROVED** (sufficient hypotheses abstracted from the paper). Let \(M\) on positive integer indices contract \(\ell^2(n)\), norm at most \(q<1\), with \(\|v\|_w^2=\sum n|v_n|^2\). Assume \(|M_{nm}|\le C/n\), \(\sup_m\sum_n|M_{nm}|\le D\), each fixed row tends to zero, and column sums tend to \(p<1\). The inverses of \(I-M_N\) for leading principal sections on \(1\le n<N\) are uniformly bounded on \(\ell^1\). For \(c_N=1,\ c_n=\sum_{m\le N}M_{nm}c_m\) at \(n<N\),
\(\limsup_N\sum_{n<N}|c_n|\le p/(1-p)\). A strict margin below one here needs \(p<1/2\).

**CHECKED** For the inverse only, allow unrelated finite matrices with the same \(q,C,D\) and columns past a fixed \(J\) of sum at most \(p_*<1\). No row limit is necessary. Writing \(H_J=\sum_{n=1}^J1/n\), one has
\[
 \|(I-M_N)^{-1}\|_1\le
 \frac{1+D(1+\sqrt{H_J CD}/(1-q))}{1-p_*}.
\]

## Why it works

**CHECKED** Each column has squared weighted norm at most \(C\sum_n|M_{nm}|\le CD\). If \(v=y+M_Nv\), then \(u=M_Nv=M_Ny+M_Nu\), so \(\|u\|_w\le\sqrt{CD}\|y\|_1/(1-q)\). Cauchy–Schwarz on the first \(J\) coordinates bounds their absolute mass in \(v\) by \(\|y\|_1+\sqrt{H_J}\|u\|_w\). Now \(\|v\|_1\le\|y\|_1+D\|v_{\le J}\|_1+p_*\|v\|_1\). This proves the explicit version without subsequences.

**PROVED** For the last-column solution take a coordinatewise limit of the uniformly summable vectors. Row decay lets the equation pass to the limit. The entry bound puts a limiting fixed vector in \(\ell^2(n)\), hence it vanishes. Low columns then contribute \(o(1)\) and the others at most \((p+\epsilon)(1+\sum_{n<N}|c_n|)\). Take limits in that order.

## Limits

Tail smallness is in absolute column mass, not a bound on individual entries. With other weights \(w_n>0\), use \(\sum_{n\le J}1/w_n\) and \(\sup w_n|M_{nm}|\) instead. Count multiplicities. A cutoff-dependent \(q\uparrow1\) can consume the gain.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. On a blocked, vacuum-subtracted Wilson response equation, keep the signs in a weighted Hilbert norm and estimate absolute columns only for high representation labels. First sum squared column weights and the full high-label column masses, including spatial translations, at the actual blocking scale. Reject if \(J,D\) diverge or the Hilbert contraction already presupposes the desired physical gap. The paper's matrix comes from fusion, not from Wilson data.
