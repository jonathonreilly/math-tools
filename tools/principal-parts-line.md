---
name: Strict invariance by principal parts on a line
does: Reduce all-degree affine-line invariance to lifting punctured local sections modulo regular sections.
use_when: Nisnevich excision is available but a full residue complex is missing.
kind: local-to-global
field: Motivic homotopy theory
status: proved
checked: CHECKED by Codex on dimension descent and monomial separation
source: https://hexagonmath.org/2612.09577v1 pp. 4–7, Definition 2.4, Theorem 3.1 and Lemmas 3.2–3.3
found: 2026-12-28
---

## Statement

**PROVED.** Let \(k\) be perfect, \(F\) a Nisnevich sheaf of abelian groups on smooth \(k\)-schemes with \(F(X)\cong F(\mathbb A^1_X)\) via pullback. Take every finitely generated field extension \(K/k\), every \(e\ge0\), and \(B\) the henselization of \(K[x_1,\ldots,x_e]\) at the origin. On \(L=\mathbb A^1_B\) use the zero section \(D\) for \(e>0\), any closed point for \(e=0\). The following test is equivalent to invariance of all Nisnevich cohomology groups under the same pullback, and also to invariance through degree one:
\[
 \operatorname{coker}(F(L)\to F(L-D))\xrightarrow{\partial}H^1_D(L,F)
 \quad\text{is onto for every such pair.}
\]
Evaluate on local schemes by continuity.

## Why it works

**PROVED.** At dimension \(d>0\) a positive-degree class on the line over a henselian stalk vanishes after inverting the last parameter \(t\) by induction and the zero section. Exchange \(t\) with the line variable in cohomology with supports. It suffices that deleting zero on the new line is split injective. The test kills the degree-one support image. Higher stalk supports vanish by acyclicity of the punctured henselization. Evaluation at one splits the additional degree-zero summand.

**CHECKED.** For the puncture argument use coordinates \(x_1,\ldots,x_{d-1},y,t\). Remove powers of \(t\) from a polynomial supporting the class. Substitution \(x_i\mapsto x_i+y^{M^i}\) with \(M\) larger than the degree gives distinct base-\(M\) powers at \(x=t=0\). The monic Hensel factor reducing to \(y^m\) gives finite support avoiding \(y=1\). Excision transports the class to a line over a base of dimension below \(d\) after inverting \(t\). Evaluation at one kills it there.

## Limits

**CITED** henselian excision and continuity as used in §2. I did not audit the transfers construction. Testing only rational points over fields drops hypotheses.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No use seen. The argument needs exact excision and a dimension drop for an algebraic support.
