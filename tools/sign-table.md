---
name: Excluding two paths by a sign table with no mixed flips
does: Pass a local prohibition on adjacent comparisons to paths of arbitrary length and to near-extremizers.
use_when: Two families of paths must each reverse a comparison sign against a fixed member of the other family.
kind: local-to-global
field: Diameter graphs and convex geometry
status: proved
checked: CHECKED by Codex by propagating a changed edge through the grid and taking compact minima
source: https://hexagonmath.org/2612.09482v2 Lemma 5 §§6.3–6.6 pp. 17–22, especially pp. 19–20
found: 2026-12-29
---

## Statement

PROVED as the grid step. Let A,B be compact metric spaces of candidates with continuous nonnegative slacks \(s_A,s_B\), closed allowed consecutive-pair relations in each space, and a continuous comparison \(S:A\times B\to\mathbb R\). On zero-slack candidates assume S never vanishes and no allowed two-by-two block of signs has both a horizontal and a vertical sign change. Then some \(\epsilon>0\) works for all finite allowed paths of candidates of slack below \(\epsilon\): the sign table is constant along every row or constant along every column. In particular it cannot change between the two ends of each path against a fixed member of the other.

## Why it works

Minimize the sum of two slacks where S vanishes. For each forbidden pattern, impose its four signs weakly and minimize the sum of the four candidate slacks over allowed blocks. Nonempty bad sets are compact and have positive minima since zero slack makes all weak signs strict. Divide by two or four as appropriate. Any horizontal flip now forces the vertical sides in each neighboring block to be constant, propagating that flip through all rows. Any vertical flip would propagate across all columns and meet it.

In the source two local diameter edges have coordinates \((a,d),(b,-f)\) and \((a',-d'),(b',f')\) with four positive heights. Use \(S=(a-a')(f+f')+(b-b')(d+d')\). A flip on one side forces one normalized slope tiny and the other large. Different endpoint types cannot flip at the same corner. For equal types a strict ordering of the unchanged radial coordinates would be required in both directions.

## Limits

Fix a positive lower bound on the four heights before the compactness argument. As heights vanish the sign margin can disappear. I did not audit all local geometric constants or the compact-to-finite reduction.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No gap use seen. A connected path of gauge data can cross a zero comparison, so a uniform nonvanishing margin would need separate proof.
- Borsuk's problem in dimension four (2026-12-29) — the paper treats cospherical diameter endpoints. For varying radii test the same local comparison on skew chords before using any path argument.
