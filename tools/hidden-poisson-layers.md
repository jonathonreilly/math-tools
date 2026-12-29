---
name: "Price a persistent split using hidden Poisson layers"
does: "Conditional majority chances in individual halves suppress one common split exponentially in the chain length."
use_when: "Independent connection intensity can be reserved on nested scales and the visible pieces may have arbitrary sizes."
kind: multiscale
field: "Long-range percolation"
status: proved
checked: "CHECKED by Codex. Recomputed the shared-edge covariance, the heavy-piece count and all constants in this sufficient version. No proof of the source’s full recursion."
source: "https://hexagonmath.org/2612.07431v1 §5, layers along a chain and the chain lemma"
found: 2026-12-28
---

## Statement

**PROVED** in §5. Here is a sufficient finite version of the argument. Fix a finite \(V\subset\mathbb Z\), a partition into pieces, \(F\subset V\), and \(a\) nested intervals \(I_b\subset V\) of even lengths \(n_b\) halving at each step. Start with each piece connected. Independently for each layer \(b\) and pair in \(F\cap I_b\) at distance at least \(L\ge1\), add a Poisson number of links of mean \(\beta/n_b^2\). Let clusters be the resulting components. Put
\[
 0<\theta\le1,\quad \delta=1/25,\quad
 \kappa=64/(\delta\theta)^2,\qquad \eta=\delta\theta e^{-\kappa}/16.
\]
Require \(\beta\ge\kappa^2,\ 2\kappa/\beta<\theta/4,\ 2\kappa/(\beta\eta)+8\kappa^2/\beta<1/2,\ 2L/n_b\le(\delta\theta)^2/32\).
For each half \(H\) of each interval require \(|F\cap H|\ge\theta |H|/3\), and probability greater than \(1/2\) that one cluster contains at least \((1-\eta)|F\cap H|\) marked points there. These events need not occur simultaneously.

Then the chance that **one union** of clusters puts at least \(\delta\theta n_b/2\) marked sites on each side in every \(I_b\) is at most
\[
 \exp[-a\beta(\delta\theta)^2(2-\log 2)/64].
\]

## Why it works

**CHECKED.** Write \(m_i=\sum_b|i\cap F\cap I_b|/n_b\) for piece \(i\). The sum is at most \(a\). Call \(i\) light if \(\beta m_i\le\kappa\). In a half let \(Z\) be the marked mass in light pieces with no link to another piece, divided by \(|H|\). Its mean \(z\) is at least \(e^{-\kappa}\) times the total light fraction. Each summand is at most \(2\kappa/\beta\). Only the edges between two pieces are counted twice in their joint isolation probability, inflating the product by at most \(\exp(\beta m_i m_j)\le e^{\kappa^2/\beta}\). Hence
\[
 \operatorname{Var} Z\le(2\kappa/\beta)z+(2\kappa^2/\beta)z^2 .
\]
On the majority event the big cluster is too large to be an isolated light piece, so \(Z\le\eta\). If \(z\ge4\eta\), Chebyshev gives probability below \(1/2\) even for \(Z\le2\eta\). Thus the light fraction is below \(4\eta e^\kappa=\delta\theta/4\).

Each shore now needs heavy mass at least \(\delta\theta n_b/4\). After losing at most \(2Ln_b\) short pairs, missing every cross-link costs at least \(\beta(\delta\theta)^2/32\) in the exponent per scale. Count only the at most \(2^{a\beta/\kappa}\) choices of heavy pieces.

## Limits

**PROVED.** For rate \(\lambda J_d\ge\lambda w/d^2\) on the necessary distances one can reserve \(\beta=3\lambda w/8\) by disjoint mark intervals since the geometric sum is at most \(4\beta/(3d^2)\). Selecting \(F\) using edges of length at most \(L/2\) preserves independence. **CHECKED.** The \(\eta\) requirement is extremely expensive. The connection rate here has no a priori relation to a gauge coupling.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** Try a positive block representation with local flags fixed before reserving links. Kill the transfer if the conditional lower intensity vanishes on allowed boundary holonomies or the cost per scale falls below the logarithm of the branching number. A probabilistic mechanism of this form also exists for purely abelian data. A separate SU(2) estimate is needed.
