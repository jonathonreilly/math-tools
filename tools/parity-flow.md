---
name: Alternating tail transport between parities
does: Move an even-supported weight to the odd sites by nearest-neighbor steps with all excess cost confined to one site per line.
use_when: An exact conditional resampling must change one parity while preserving every other label.
kind: comparison
field: Discrete Gaussian sampling
status: proved
checked: CHECKED by Codex by telescoping, Poisson summation and a direct comparison of forward and reverse mass. Numerical threshold proofs not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/designs/d-lattice/proofs.md#3-the-walk §3 Lemma 5, following Gärtner | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Edges/Statement.lean#L31-L46 Line, Parity, Numbers | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Edges/Main.lean#L11-L27 ends and room7
found: 2026-12-22
---

## Statement

**PROVED** in 000013 for Gaussian lines. **CHECKED** sufficient form. On \(\mathbb Z\) let \(w_n>0\) be summable, with \(w_{\pm1},w_{\pm2},\ldots\) each nonincreasing on its own ray, and take site zero as even. Write \(E,O\) for the even and odd total weights. For
\[
 \mu\ge1+\max(0,O-E)/w_0
\]
there is a nearest-neighbor substochastic kernel sending the unnormalized even weights to \(w_n/\mu\) on odd sites. If \(w_n=C\exp(-(n-t)^2/(2a))\), \(a>0,\ |t|\le1\), a sufficient upper allowance for \(\mu-1\) is
\[
 2\sqrt{2\pi a}\,e^{1/(2a)}
 \sum_{j\ge0}\exp(-\pi^2a(2j+1)^2/2).
\]
The source gives \(\mu=1+2^{-7}\) for \(a\ge1.4167164944\).

## Why it works

Give the edge between sites \(\pm(n-1)\) and \(\pm n\), \(n\ge1\), the mass \(\sum_{j\ge0}(-1)^j w_{\pm(n+j)}\). Both signs use the same rule. Alternating tails are nonnegative. The two incident edges sum to \(w_n\) away from zero, and to \(w_0+O-E\) at zero. Divide the outgoing masses at even sites by \(\mu w_n\), sending leftover probability to failure. At each odd site the two incoming weighted contributions sum to \(w_n/\mu\). For the Gaussian, take the Fourier transform at half-integers by Poisson summation to bound \(|E-O|\), then use \(w_0\ge C e^{-1/(2a)}\).

For disjoint lines partitioning each step's state space, use a common \(\mu\). A move must flip exactly its designated parity and leave the others unchanged. Starting with weights on all-even labels and applying one such step for each requested odd label gives the target restricted weights times \(\mu^{-h}\) for \(h\) flips, by induction. The same normalizer as at the start is implicit.

## Limits

This is transport with possible killing. Conditional on success one must renormalize. The exact success probability on a line is \(O/(\mu E)\). If \(h\) grows, even tiny fixed overheads can accumulate. Equal parity totals permit \(\mu=1\), but this does not imply contraction of an arbitrary observable. I did not check finite-precision implementations.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open test.** Seek a positive expansion whose flux-changing moves form lines with decreasing tails after conditioning. Test the smallest nontrivial recoupling first. Negative weights, or a need for a fixed loss on each of a growing number of lines, invalidate the proposal. Local balance on abelian fluxes would supply no group separation.
