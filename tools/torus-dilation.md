---
name: Generating projective symmetries from a torus and a dilation
does: An odd additive defect on a projective line vanishes once a second scaling symmetry is available.
use_when: A symbol changes by constants under a nonsplit torus and is unchanged by one dilation.
kind: rigidity
field: Algebraic K-theory
status: proved
checked: CHECKED by Codex by matrix multiplication, image size and determinant classes
source: https://hexagonmath.org/2612.06988v1 §§4–5, (11)–(14) and Lemma 5.1
found: 2026-12-26
---

## Statement

PROVED for \(c=9\) in characteristic at least seven. CHECKED extension. Let \(k\) be a finite field of odd order, \(d\) a nonsquare in \(k^\times\), and \(c\in k^\times\) with \(c^2\ne1\). Then \(D(t)=ct,\ T_s(t)=(st+d)/(t+s)\) for \(s\in k\) generate \(\mathrm{PGL}_2(k)\). If \(F\supset k\), \(h:\mathbf P^1(F)\to A\) with \(A\) abelian without 2-torsion satisfies \(h(Dt)=h(t),\ h(T_st)=h(t)+h(s),\ h(-t)=-h(t)\), then \(h=0\).

## Why it works

CHECKED. Multiply \(DT_{-x/c}D^{-1}T_x\). Its affine slope is \((x^2-c^2d)/(x^2-d)\) and intercept \(-xd(c^2-1)/(x^2-d)\). Compose with the inverse for \(-x\) to translate by twice the intercept. Zero has one preimage, other values at most two, so these shifts generate the additive group by cardinality. Inversion \(T_0\) gives lower transvections, hence the projective special linear group by elimination. A nonsquare norm \(a^2-db^2\) from the quadratic field exists by cyclicity, with \(b\ne0\). Thus \(T_{a/b}\) gives the missing determinant class. Each word changes \(h\) by a constant. Negation fixes infinity so its constant vanishes.

## Limits

PROVED in §4. The dilation emerges by applying a symbol relation twice, since \((\sigma-\sigma^2)^2=-3\) on cubic trace-zero elements for cyclic generator \(\sigma\). Characteristic five gives negation directly for 9. Three requires the separate identity. I did not audit the full symbol reduction or the CITED norm residue theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No Wilson use identified. The finite field cardinality argument does not extend verbatim to compact Lie groups.
- Cyclic generation of Brauer torsion (2026-12-26) — the paper applies this to degree-six constant extensions. A characteristic-zero analogue would need a new translation-generation argument. This does not imply cyclicity of individual division algebras.
