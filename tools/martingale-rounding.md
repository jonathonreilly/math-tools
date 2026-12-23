---
name: Martingale rounding with contracting fractional error
does: Push probabilities to the endpoints exponentially fast in mean rounding loss while preserving their expectations and controlling the rank of the rounded table.
use_when: A fair adaptive update can use a step proportional to the nearer boundary and the histories factor over rows and columns.
kind: concentration
field: Probability and matrix decompositions
status: proved
checked: CHECKED by Codex using a fractional moment and a multilinear expansion. No independent-entry conclusion inferred.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000022-io-from-lpn/tex/pads.tex#L36-L44 proof of part (b), Rank and Errors | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000022-io-from-lpn/tex/walk.tex#L5-L13 walk interpretation
found: 2026-12-22
---

## Statement

**PROVED** in 000022 for bit tables. Let \(0\le b\le1,\ p_0\in[0,1]\) be fixed, \(d(p)=\min(p,1-p)\). Let signs \(\sigma_t\) be fair conditional on the past and set \(p_t=p_{t-1}+b\sigma_t d(p_{t-1})\). Then \(Ep_h=p_0\) and
\[
 E d(p_h)\le \sqrt{d(p_0)/2}
 \left((\sqrt{1+b}+\sqrt{1-b})/2\right)^h
 \le \sqrt{d(p_0)/2}\,e^{-hb^2/8}.
\]
This bounds the mismatch probability between rounding at \(1/2\) and a conditionally Bernoulli \(p_h\) draw. On a finite table start every cell at the same \(p_0\). If the sign bits at time \(t\) form an \(\mathbb F_2\)-matrix of rank at most \(D_t\), the matrix of rounded bits has rank at most \(\prod_{t=1}^h(1+D_t)\). Fairness is needed only along each cell's history for the expectation bound.

## Why it works

**CHECKED.** The mean step is zero and the interval is invariant. The nearer-end distance after a step is bounded by the old distance times \(1+b\) or \(1-b\) with equal probabilities, including when the nearer end switches. Use the square root before averaging. The square of its contraction factor is \((1+\sqrt{1-b^2})/2\le1-b^2/4\), and \(d\le\sqrt{d/2}\). The rounded bit is one common Boolean function of the \(h\) bits. Expand in multilinear monomials over \(\mathbb F_2\). Entrywise products of rank-one tables are rank at most one, giving the stated product after summing over subsets.

## Limits

Correlated cells may all err at once. The source adds randomness for a separate within-column independence property. A deterministic adversarial sign need not contract. Rank may grow exponentially in the number of steps.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, exploratory.** A nontrivial conditional probability evolving under successively revealed blocks is a martingale. Check for two-sided fluctuations of order its distance from the boundary. A constant filtration, a near-deterministic increment or an abelian example with identical fluctuation control defeats a gap inference. Endpoint polarization can also signal coexistence.
- **Matrix rigidity over \(\mathbb F_2\) · ARGUED.** The rank and Hamming error give an upper-bound mechanism if an explicit matrix admits such a history. The representation itself is the missing input.
