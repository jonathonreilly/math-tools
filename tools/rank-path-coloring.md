---
name: Finite dependence by ranked path decomposition
does: Give a bounded-degree proximity graph an equivariant proper coloring with a fixed additive dependence range.
use_when: A global path decomposition is allowed but distant observed runs must be independent.
kind: construction
field: Probability and metric geometry
status: proved
checked: CHECKED by Codex on the two rank constraints, the missing-site factorization and the enlarged observation windows.
source: https://hexagonmath.org/pdf/2612.08166v1 pp. 5–7, Lemmas 2.1–2.2 and (5), application p. 9 §3.4
found: 2026-12-26
---

## Statement

PROVED. In a proper separable metric space let \(P\) be a locally finite simple point process whose restrictions to Borel sets at distance \(>R\) are independent. Join distinct points at distance at most \(L>0\), with maximum degree at most an integer \(\Delta\ge2\) almost surely. An isometry-equivariant probability kernel gives a proper marking with at most \(4^{\Delta^2}\) colors such that the marked process has dependence range \(R+2L\).

## Why it works

Assign independent continuous uniform labels. Orient toward larger labels and classify each arrow by the rank of its head among the tail's neighbors and vice versa, ranks by label. In each class at most one arrow enters and one leaves. Strict increase forbids cycles. Independently on each path and class use the CITED stationary one-dependent proper four-color law of Holroyd–Liggett. For a word \(w\) of length \(m\) it assigns \(B(w)/(2^m(m+1)!)\), with \(B(\varnothing)=1\), zero on improper words, and otherwise the sum over deleting one letter. The paper rederives the missing-site factorization. Use the tuple as the mark.

CHECKED. A finite observed set splits into consecutive runs. One missing vertex makes each run independent of the union of the others. Even a connection outside the window therefore leaves the law unchanged. The induced runs require only labeled points within distance \(L\). Two windows at distance \(>R+2L\) have independent enlarged inputs and the conditional law factors. This second condition is essential.

## Limits

A marking kernel need not be a bounded-radius function of independent marks. In the net application a weak limit may retain ties at the forbidden distance. The paper uses it only for centers and performs a color-ordered sweep of dense samples in open balls. I did not check the optimal line-range asymptotics.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Possible scheduling device for randomized collars, with no direct gap estimate. Test whether the dependence radius in physical units stays bounded after all updates. Independence of colors alone does not decouple gauge fields.
- Finitely dependent colorings of transitive graphs (2026-12-26). ARGUED. Reducing the palette while retaining short range requires more than taking the full tuple. Check a regular tree first.
