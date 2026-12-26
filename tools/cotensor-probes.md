---
name: Recovering enriched density with cotensors
does: Build one filtered presentation of a left-exact enriched functor even when points do not detect equivalences.
use_when: The tensor unit misses morphisms but compact probes can be moved to the source.
kind: local-to-global
field: Enriched higher category theory
status: proved
checked: CHECKED by Codex on variance and the tensor test for compact probes
source: https://hexagonmath.org/2612.08303v1 §1 base assumptions and §3 filtered presentation
found: 2026-12-26
---

## Statement

PROVED. Let \(\mathcal V\) be presentably symmetric monoidal with tensor preserving colimits separately, generated under filtered colimits by its essentially small compact objects, including the unit and closed under tensor. Let \(A\) be a small enriched \(\infty\)-category with finite conical limits and cotensors \(c^d\) by compact \(d\), meaning \(A(t,c^d)\simeq[d,A(t,c)]\). Suppose enriched \(F:A\to\mathcal V\) preserves these. Put \(G(a)=\mathrm{Map}_{\mathcal V}(1,F(a))\) on the underlying category \(A_0\). Then \(I=(\int_{A_0}G)^{op}\) is filtered and
\[
 \operatorname{colim}_{(a,x)\in I} A(a,-)\ \longrightarrow F
\]
is an equivalence in enriched functors.

## Why it works

The total category of elements has finite limits by lifting cones through \(G\). Enriched Yoneda provides the cocone. Its colimit \(H\) maps equivalently on points at every object by ordinary density and compactness of the unit. Apply this at \(c^d\), since both sides preserve the cotensor, to obtain equivalence on maps from every compact \(d\) at \(c\).

## Limits

CHECKED. Mapping from compact \(e\) into \([d,-]\) tests against \(e\otimes d\), still compact. Thus filtered colimits commute with this internal hom. An arrow \(a\to b\) reverses direction on corepresentables, explaining the opposite. In categories, the core alone misses noninvertible arrows. I did not check the later large-universe coherence arguments.

## Tried on

- Yang–Mills (2026-12-26) — No quantitative consequence for the transfer operator. The use is in enriched exactness questions.
