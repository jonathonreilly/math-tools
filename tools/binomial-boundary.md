---
name: Binomial supporting lines for a thick Boolean boundary
does: Propagate a sharp atom bound together with its cumulative probability through a split that loses one level of thickness.
use_when: One branch has a weaker threshold but its boundary fits into the probability difference between the branches.
kind: concentration
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex by reducing the induction to one affine identity and checking the contraction obstruction.
source: https://doi.org/10.5281/zenodo.25645343 PAPER.md, Theorems 1, 3, 4 and 8, Lemma 2 and Table 2.
found: 2026-12-28
---

## Statement

**PROVED.** For independent Bernoulli \(p\in(0,1)\) bits, set \(q=1-p\), \(b(m,j)=\Pr(\mathrm{Bin}(m,p)=j)\), \(B(m,j)=\Pr(\mathrm{Bin}(m,p)\le j)\). For integer \(k\ge1,\ d\ge0,\ m=k-1+d\) define
\[
 L^k_d(x)=b(m,k)+(dp/(kq)-1)(x-B(m,k-1)).
\]
If a down-set in the finite Boolean cube contains every set of size below \(k\) and has probability \(x\), its minimal excluded elements have total probability at most
\(\inf_d L^k_d(x)\le b(\lfloor k/p\rfloor,k)\).

The same envelope at \(k=1\) bounds \(\Pr(f=t)\) in terms of \(x=\Pr(f<t)\) for a multilinear polynomial with nonnegative coefficients, zero constant and \(t>0\). Use \(k=2\) if every nonzero monomial contains a variable with linear coefficient strictly between zero and \(t\), or if \(f\) counts contained edges in a simple family of nonempty sets meeting pairwise in at most one point and \(t\) is an integer at least two.

## Why it works

**CHECKED.** With branch masses \(s,r\), boundary masses \(y,z\) on bits \(0,1\), use \(z\le s-r\) as well as the branch envelopes. For \(d\ge1\), the paper's two Pascal identities combine without cases into
\[
 L^{k+1}_d(qs+pr)=qL^{k+1}_{d-1}(s)+
 p\frac{kL^k_d(r)+s-r}{k+1}.
\]
Slopes match directly. At \(s=B(k+d,k),r=B(k+d,k-1)\) the constant check is Pascal's rule since \(s-r=b(k+d,k)\). Thus the right side majorizes \(qy+pz\). Index zero is the complement bound. At thickness one use the same line on both branches if nonempty. For an empty upper branch use \(qL^1_j(s)+ps=L^1_{j+1}(qs)\). Adjacent lines meet at successive binomial knots and their slopes straddle zero at the maximizing knot.

For the first polynomial claim split away variables without linear coefficients until equality forces a minimal exclusion. For the second, split at a qualifying singleton, keeping thickness two on the zero branch. Subtract its coefficient on the one branch and use thickness one. Equality there forces strict subthreshold on the zero branch. For linear hypergraphs without singletons, contraction creates no duplicates since a collision would require a common edge subset of size at least two.

## Limits

The bits are independent. Fixed-size sampling needs separate transfer. **CHECKED** why arbitrary weighted contraction fails. At \(p=7/10\), \(f=2x_1x_2+2x_3x_4\), \(t=2\), the sublevel and atom masses are \((1-p^2)^2\) and \(2p^2(1-p^2)\). Substitution exceeds \(L^2_1\) by \(1029/20000\). This is a weighted counterexample only. The deposited Lean and census claims were not replayed.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use. A plaquette defect count under a Wilson law does not supply independent bits or the nested threshold comparison.
- Grebennikov–Kwan anticoncentration for general set systems (2026-12-28), ARGUED. Try retaining the parent branch's spare inequality when contraction duplicates monomials. The weighted example kills induction on that branch alone.
