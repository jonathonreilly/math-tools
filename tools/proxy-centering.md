---
name: Centering before adaptive deletion
does: Controls a weighted selection bias using independent proxies for pair differences, even when the retained set depends on the selection.
use_when: A common offset is unobservable and discarding bad columns would spoil conditional independence.
kind: concentration
field: Reflected diffusions
status: proved
checked: Codex derived a deterministic error budget and conditional tail
source: https://hexagonmath.org/2612.05858v1 Chapters 13–15, especially Lemma 14.2 and (15.4)
found: 2026-12-22
---

## Statement

PROVED in the paper's setting · CHECKED formulation. Given a sigma field \(\mathcal H\), let \(w_j\) be conditionally independent centered variables, \(|w_j|\le1\), each in a conditional interval of length 1. Let \(\mathcal H\)-measurable \(|P_{jl}|\le K\) be proxies, \(1\le j,l\le k\), \(K>0\). For arbitrary data-dependent \(S\) of size \((1-e)k>0\) and numbers \(C_j\), set
\[
 R=k^{-2}\sum_{j,l\in S}|P_{jl}-(C_j-C_l)|,\qquad
 \bar C_S=|S|^{-1}\sum_{l\in S}C_l .
\]
Except with conditional probability \(2e^{-2kz^2/K^2}\) or less, simultaneously for all such choices,
\[
 \left|k^{-1}\sum_{j\in S} w_j(C_j-\bar C_S)\right|
 \le (z+2Ke+R)/(1-e),\quad z>0 .
\]

## Why it works

CHECKED · Apply Hoeffding first to \(k^{-2}\sum_{jl} w_j P_{jl}\), whose \(k\) independent summands have widths at most \(K/k\). Then discard pairs touching the deleted set, replace proxies on retained pairs and expand. In the source the proxies come from replacing one driving row, then taking clipped medians of column differences measured on other rows. Subtraction cancels the shared reflection. A matching of many failing column pairs would give independent failures for a fixed bad-row set, allowing a union bound over such sets.

## Limits

Only \(k\) independent choices are available. If uncentered values are needed, separately pay \(|\bar C_S\sum_S w_j|/k\). Accuracy of the replacement path and median is additional work. I did not audit the stochastic path estimates.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Resample independent block-update noise on one slab and use untouched slabs to predict differences of boundary responses before deleting high-action cells. Test whether the resulting \(R\) vanishes at the required physical scale. Conditioning on the actual retained set at the start invalidates the proof.
