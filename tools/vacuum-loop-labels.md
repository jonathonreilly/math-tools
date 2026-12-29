---
name: Separating sewing labels by vacuum return amplitudes
does: Recover each label projector from compressed loop operators even when individual twists have repeated eigenvalues.
use_when: A comparison intertwines observable loops but the decomposition at a cut is hidden.
kind: rigidity
field: Conformal blocks and modular functors
status: proved
checked: CHECKED by Codex by projector interpolation. Separation of the actual skein labels is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/andersen-ueno-cft-wrt.html §§4–6, AM 4.8, AM 4.11, AM 4.13–14
found: 2026-12-28
---

## Statement

**CITED** AM 4.13 establishes label separation for skein modular functors. **PROVED** AM 4.14 uses this for comparison up to sewing normalizations. **CHECKED** linear step. Let \(V=\bigoplus_{\mu\in L}V_\mu\) with a finite label set. For each probe \(b\), let \(C_b\) act on \(V_\mu\) as \(e_{b\mu}I\). Assume for every ordered pair \(\mu\ne\nu\) some \(b=b(\mu,\nu)\) separates their values. Then
\[
P_\mu=\prod_{\nu\ne\mu}
 \frac{C_{b(\mu,\nu)}-e_{b(\mu,\nu),\nu}I}
 {e_{b(\mu,\nu),\mu}-e_{b(\mu,\nu),\nu}}
\]
is the projection onto \(V_\mu\). Any map intertwining the probes on two spaces with the same scalar table intertwines these projections.

## Why it works

**CITED**. In the four-point sphere cut into two three-point pieces, start in the trivial sewing channel, double half-twist across the cut and project back. Use the resulting scalar on the vacuum component as the observable, varying the auxiliary label with the pair. The full twist need not preserve the vacuum component. **CHECKED**. The displayed product restricts to 1 on its target label and has one vanishing factor on each other label. Thus pairwise tests suffice even when no probe has simple spectrum.

## Limits

Compression must be repeatable with projection between trials. Powers of a compressed operator can differ from a compression of powers. Small separating differences in the denominator amplify errors. A label projector leaves arbitrary multiplicities within its range. Comparison of modular functors still needs sewing compatibility, the extension from genus zero and control of label-dependent scalars. Projectivizing removes only global scalars at each space.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Try resolving boundary channels by closed loop insertions. Two inequivalent states with identical probe values defeat separation. Even perfect separation of centre parity leaves the entire neutral multiplicity space. No uniform bound from this alone.
