---
name: Laplace continuation by a positive average over labels
does: Eliminates all visible growing exponents of a signed family using one real-axis continuation and a shared lower envelope.
use_when: Individual transforms may have cancelling poles but the trivial component has a known continuation.
kind: rigidity
field: Analytic number theory
status: proved
checked: CHECKED by hand here using the Taylor radius argument, absolute domination and residues. The arithmetic envelope remains an input.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L1357-L1459 (§4, location proposition)
found: 2026-12-27
---

## Statement

**PROVED in the finite character setting. CHECKED reformulation.** Let finitely many real locally integrable \(V_h(t)\), \(t\ge0\), have a common polynomial lower bound \(-P(t)\) with \(P\ge0\), and absolutely convergent Laplace integrals sufficiently far right. Let \(p_h>0,\ \sum p_h=1\). If the Laplace transform of \(\sum p_h V_h\) continues holomorphically along the entire positive real axis, each individual integral converges absolutely and defines a holomorphic function in \(\Re z>0\).

Consequently if a fixed linear combination has there a meromorphic continuation from the initial half-plane of the form \(\sum_\lambda a_\lambda/(z-\lambda)\) with distinct locally finite poles and normal convergence of the regular remainder near each pole, every \(a_\lambda\) with \(\Re\lambda>0\) is zero.

## Why it works

**CHECKED.** Add \(P\) to every component. Its transform has no positive singularity. Write \(U=\sum p_h(V_h+P)\). At a positive abscissa of convergence \(a\), analytic continuation gives a center \(c>a\) close enough that the Taylor series in \(c-z\) reaches some \(0<x<a\). Coefficients are \(\int t^j e^{-ct}U(t)\,dt/j!\), all nonnegative. Monotone convergence gives a finite integral at \(x\), impossible. Now \(|V_h|\le U/p_h+P\). Holomorphy follows on each smaller half-plane, so every projected residue vanishes.

**PROVED in the paper.** The mean retains the ordinary zeta type, with no real zero in the open strip. Projecting against a character after domination isolates a signed order times two nonvanishing interval transforms. A single moving interval suffices here. The separate recurrence argument needs arbitrary lists.

**CITED.** Landau and Liu supply the precedent. The one-sided bound comes from §3 and the Dec 19 symmetric-powers paper [H]. No other family 387 manuscript is required.

## Limits

**CHECKED.** Opposite exponentials \(e^t,-e^t\) have zero mean and violate the shared lower bound. The cost \(1/p_h\) matters for quantitative use. Extension gives neither convergence on the boundary nor signs of boundary residues.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** For finitely many twisted correlations test a common lower bound after weighting by \(e^{mt}\), and absence of positive-real singularities for the averaged transform. First check the neutral projection. A neutral light state visible to it already violates the second premise. A gap only for charged twists would miss the target.
