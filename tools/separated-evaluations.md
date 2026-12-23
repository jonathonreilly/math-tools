---
name: Finite rows for maxima over a semiring spectrum
does: Decide universal homogeneous comparisons by one scalar row per positive-side term.
use_when: Different observables may maximize at different characters and separated products can be made small.
kind: comparison
field: Asymptotic tensor rank
status: proved
checked: Codex checked the finite rounding error, common row choice and passage of strict violations
source: https://hexagonmath.org/2612.05887v1 §2.3 and §§3–5, abstract semirings, rounding and scalar criterion
found: 2026-12-22
---

## Statement

PROVED. Let a commutative unital semiring have a nonempty compact family $\Delta$ of unital homomorphisms to $\mathbb R_{\ge0}$ in the pointwise topology. Put $r(X)=\max_\phi\phi(X)$. For each $p\ge2$ suppose one can choose $p$ blocks $B_s$ with $r_s=r(B_s)>0$ along a sequence where $\eta=\max_{s\ne t}r(B_sB_t)/(r_sr_t)\to0$. Take $a,b,m\ge1$, nonnegative real weights $u_i,v_j$, and polynomials $P_i,Q_j$ in $m$ variables with nonnegative integer coefficients homogeneous of the same positive degree. Then
\[
 \sum_{i=1}^a u_i r(P_i(X))\le\sum_{j=1}^b v_j r(Q_j(X))
\]
for all tuples iff it holds with each $r(P(X))$ replaced by $\max_{s\le a}P(x_s)$ for all lists of nonnegative real rows $x_s$ of length $m$.

## Why it works

CHECKED. Keep a maximizing character per left term. This preserves the left and only lowers the right. Conversely, duplicate a lone row if necessary. For scale $L$ take $X_i=\sum_s\lfloor Lx_{si}/r_s\rfloor B_s$. Write $M=\max x_{si}$. Since $y_s=\phi(B_s)/r_s$ satisfy $y_sy_t\le\eta$, at most one exceeds $\sqrt\eta$. Thus a single row dominates all $\phi(X_i)/L$ up to $(p-1)M\sqrt\eta$. A maximizer of $B_s$ attains that row within $-\max r_t/L$ and $+(p-1)M\eta$. Let $\max r_t/L\to0$. Continuity, monotonicity and homogeneity transfer any strict violation.

## Limits

CITED inputs for tensors include Strassen spectral duality and the acute rectangular rank exponent. The paper separates shapes using strict diameter loss under mixing. I did not verify those external theorems. Without separation only scalar sufficiency follows.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open as a stress test. Try an inequality using only maxima of positive multiplicative transfer characters. Test different maximizers in the scalar rows before assuming the same state dominates all terms. A normalized trace is generally not a maximum. No direct inference of a Wilson violation.
