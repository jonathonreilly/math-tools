---
name: Transferring spectral rank from three Euclidean times
does: Turns an intermediate-time matrix plateau and a finite-volume separation into a rank bound with explicit leakage.
use_when: The spacing of the first levels may vanish polynomially and the probes need not detect the entire finite-volume spectrum.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: proved
checked: Codex checked the squared multiplier, window error, rank bound and the two-probe converse under explicit visibility.
source: https://doi.org/10.5281/zenodo.25646310 §6, pp. 8–9, (6.1)–(6.3) and https://doi.org/10.5281/zenodo.25646302 §8.2, p. 14, Theorem 8.1
found: 2026-12-27
---

## Statement

**PROVED** (quantitative form). Let \(C(t)=\int_{[0,\infty)}e^{-tE}d\mu(E)\) for a finite positive semidefinite matrix measure. Suppose for \(j=0,1,2\),
\(\|e^{m(k+j)}C(k+j)-G\|_{\rm op}\le\epsilon\), \(G\ge0,\ k\ge0,\ m>0\).
Write \(d\nu=e^{-k(E-m)}d\mu\). For \(0<h<m\), \(I=(m-h,m+h)\),
\[
\|\nu(I^c)\|\le4\epsilon/(1-e^{-h})^2,\qquad
\|\nu(I)-G\|\le\epsilon+4\epsilon/(1-e^{-h})^2.
\]
Thus if \(\nu(I)\) has rank at most \(s\) along a sequence for which the last error tends to zero and \(G\) is fixed, then \(\operatorname{rank}G\le s\).

## Why it works

**CHECKED** The second difference of the three rescaled matrices is \(\int(1-e^{m-E})^2\,d\nu\). This is a positive matrix, and outside the window the multiplier is at least \((1-e^{-h})^2\). In the paper a visible lowest state below the window would contribute a polynomially large atom, contradicting the leakage bound. A nonzero limiting matrix forces a state inside. A separation greater than \(2h\) from the next state at rest then gives rank one. **CITED** The rest probes must span the limiting multiplet.

**PROVED** A complementary two-time test uses just two probes. If the contribution below \(b\) has at most one common vector direction, \(C(t+a)-e^{-ba}C(t)\) for \(a>0\) cannot be positive definite. Test perpendicular to that direction. Conversely if the measure on energies at most \(M<b\) has positive definite total matrix, this difference is positive definite for large \(t\). The positive part dominates \((e^{-aM}-e^{-ab})e^{-Mt}\mu([0,M])\), while the negative part has norm at most \(e^{-ab-bt}\|\mu([b,\infty))\|\).

## Limits

**CHECKED** A scalar probe orthogonal to a whole sector misses it identically. The converse needs visibility. A positive signal in continuous spectrum need not be an isolated particle. I did not verify the source's construction of spanning probes by analytic boosts or the lattice isolation estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), open as a falsifier. In a fixed physical phase take centered probes from different symmetry sectors. A certified positive direction of \(C(t+a)-e^{-ba}C(t)\) rules out a proposed lower edge \(b\) there. Subtract errors in both time samples. A negative result on finitely many probes never establishes the full gap.
