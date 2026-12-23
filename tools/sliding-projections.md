---
name: Averaging nested projections across an overlap
does: Improve a weak finite-interval Poincaré estimate to a bound on the angle between two fixed spaces.
use_when: Shifting one boundary moves the entire local energy defect to a fresh generator.
kind: decay-and-gaps
field: Spectral theory of group walks
status: proved
checked: Codex by hand, derived the sharper common-projection estimate below and checked the block constant
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000146-inner-product-depth-two-threshold/tex/rerouting.tex#L11-L39 (Poincaré inequality, steps 2 and 3)
found: 2026-12-22
---

## Statement

PROVED for a triangular matrix walk. CHECKED abstract strengthening. On a Hilbert space take finitely many unitaries $S_i$, set $D_i=1-S_i$, and let $P$ project onto their common fixed space. Suppose
$$\|(1-P)v\|^2\le C\sum_i\|D_iv\|^2.$$
Let $L,R$ be orthogonal projections with intersection of ranges equal to $\operatorname{ran}P$. Suppose $R=R_0\le R_1\le\cdots\le R_m$ are orthogonal projections, $m\ge1$. For $f\in\operatorname{ran}L$ and each $k=1,\ldots,m$, assume $D_iR_k f=0$ except possibly for a distinct index $i_k$, and $D_{i_k}R_{k-1}f=0$. Then
$$\|RL-P\|^2\le 4C/(m^2+4C).$$
For the paper's consecutive intervals of lengths $2u$ overlapping in $u$ inside $[0,3u)$, use suffixes $[u+k,3u)$, $m=u-1$. The possible defect is the generator crossing the left endpoint.

## Why it works

CHECKED. Subtract $Pf$. For $v=m^{-1}\sum_{k=1}^m R_k f$ we have $Pv=0$ and, crucially, $Rv=Rf$. Thus
$$m^2\|Rf\|^2\le C\sum_k\|D_{i_k}(R_k-R_{k-1})f\|^2
\le4C(\|f\|^2-\|Rf\|^2).$$
The increments are orthogonal. Retaining $Rv$ avoids converting a lower bound on a sine to an upper bound on a cosine.

For a finite line of block complements $Q_i=1-L_i$, let nonneighbors commute and adjacent fixed-space cosines be at most $c<1/2$. The two-projection decomposition (CITED) gives $\Re\langle Q_i f,Q_{i+1} f\rangle\ge-c\|Q_i f\|\|Q_{i+1} f\|$. Commuting pairs contribute nonnegatively, so $(\sum Q_i)^2\ge(1-2c)\sum Q_i$. The displayed estimate reaches $c<1/2$ if $12C<m^2$.

## Limits

A common defect repeated at every cut loses the squared denominator. This is a gap for a sum of local differences. I did not check the source's construction of the generators or the entire crossing theorem.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open. In a Wilson cylinder use conditional expectations fixing successively shorter exteriors, with local heat-bath reflections $S_i=2E_i-1$. Verify the single moving boundary on three slabs by conditional independence. First kill test — can the three-slab $C$ at fixed physical width beat $(u-1)^2/12$ uniformly in spacing? Even success controls a redraw generator. This generic test lacks a transfer comparison. The [weighted window version](window-energy.md) uses a different predictor to control the trace directly, with its variance bound still open. Neither argument supplies a mechanism excluding weak U(1).
- Spectral gap of frustration-free spin systems (2026-12-22) — ARGUED, open for a proposed chain. Check whether the local ground-space projections obey the moving-boundary hypothesis.
