---
name: Excluding a braided Morita partner by orbit dimensions
does: Obstruct positive central maps of fusion rings by the minimum size of a nonintegral orbit sum.
use_when: A conjugating invertible object permutes the irrational-dimension simples in long orbits.
kind: rigidity
field: Subfactors and fusion rings
status: proved
checked: CHECKED by Codex via the orbit dimension inequality below. Categorical alpha-induction is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/asaeda-haagerup-subfactor.html §7, AV 4.16–17 and AV 4.23
found: 2026-12-28
---

## Statement

**PROVED** AV 4.23 excludes braided fusion categories categorically Morita equivalent to one with the Haagerup rules over an algebraically closed field. **CHECKED** portable ring obstruction. Let \(R\) be a fusion ring with positive Frobenius–Perron dimensions \(d_i\) on its simple basis and \(D=\sum d_i^2\notin\mathbb Z\). Suppose a group of invertible basis elements acts by conjugation, and **each orbit of noninteger-dimensional simples** has dimension sum greater than \(\sqrt D\). Then no fusion ring \(S\) of global Frobenius–Perron dimension \(D\) has a unital ring map into the centre of \(R\) carrying each simple to a nonnegative integral sum of simples.

## Why it works

**CHECKED**. The dimension character after the map is strictly positive on simples. A simple cannot map to zero because its product with its dual contains 1. The positive dimension character is unique by Perron–Frobenius applied to the sum of fusion matrices. Thus each image has dimension at most \(\sqrt D\). Centrality makes its coefficients constant on each conjugation orbit. No nonintegral simple fits, forcing all dimensions of \(S\) integral, contradicting \(D\).

For Haagerup take the six basis elements \(a^i,a^ir\), \(0\le i<3\), with \(a^3=1,\ ra=a^2r,\ r^2=1+(1+a+a^2)r\). Thus \(d=d_r=(3+\sqrt{13})/2\), \(D=3+3d^2=6+9d\). Conjugation cycles the latter three, and \(9d^2-D=6d^2-3>0\). **CITED**. A braided Morita partner would provide just such a central map by alpha-induction and preservation of global dimension. Surjectivity is unnecessary.

## Limits

Integrality of \(D\), smaller orbits or signed images defeat this test. It concerns positive Frobenius–Perron dimensions, independent of any signed categorical trace. It says nothing about a mass threshold.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No direct application. The ordinary SU(2) representation ring has infinitely many simples of integral dimension. Both the size budget and the irrationality obstruction disappear.
