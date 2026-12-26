---
name: Merging two pure-state classes by a reduced HNN extension
does: Join a selected pair of irreducible representation classes while every old pure state still extends uniquely.
use_when: Two inequivalent states have unique peaks on decreasing projection sequences with matching traces.
kind: construction
field: C*-algebras
status: proved
checked: Codex checked the exceptional short words and pointwise-to-uniform endpoint step by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Naimarks-problem-in-ZFC-September-24-2026/naimark-counterexample-zfc.pdf §§2–4, peaking expectation, reduced HNN construction and bridge theorem
found: 2026-12-22
---

## Statement

CHECKED general test. For a unital inclusion $A\subset B$ with conditional expectation $E$ onto $A$, if decreasing projections $p_n$ peak at a pure state $h$ and $\|p_n(b-Eb)p_n\|\to0$ on a dense linear span, the only extension is $hE$. Its GNS vector and that of any competing extension are fixed by the peaks. A second such sequence $q_n$ is joined to it if a unitary carries all $p_n$ to $q_n$. If instead $\|q_n b p_n\|\to0$ on a dense span, no common irreducible representation can realize both extensions, by cyclicity.

PROVED. Let $A$ be unital with a faithful tracial state $\tau$ and no finite-dimensional irreducible representations. Let $p_n^i$ ($i=1,2$) decrease from $1$ at $n=0$ with identical trace sequences strictly decreasing to zero. Assume each sequence has just one state $f_i$ taking value one on all terms, and these pure states have inequivalent GNS representations. Put $D_i=C^*(p_n^i)$, with the isomorphism $\theta(p_n^1)=p_n^2$. The reduced HNN extension adjoining a stable unitary $v$ with $vdv^*=\theta(d)$ has faithful extending trace and faithful trace-preserving expectation onto $A$. Every pure state of $A$ has a unique state extension. These are pure and their GNS classes merge exactly the two prescribed classes among old states. Simplicity passes from $A$.

## Why it works

On $d_n^i=p_n^i-p_{n+1}^i$ take the normalized compressed trace and at infinity take $f_i$. Excision gives convergence, hence expectations onto $D_i$. Form the reduced amalgamated product of $F=M_2(A)$ and $G=M_2(D_1)$ over $D_1\oplus D_2$ diagonally, using $\theta^{-1}$ on the second coordinate in $G$. Take the first corner and $v=e_{12}^F e_{21}^G$.

Excise two old pure states by decreasing positive contractions $x,y$ of state value one with $\|x(a-h(a))x\|\to0$ and likewise for $y$. Test equal states and inequivalent pairs other than the target. A centered alternating core $w$ starting and ending in off-diagonal $G$ letters satisfies $(1-P)w(1-P)=0$ for $P$ selecting words starting in $G$. Since $\|dP\|\le\|E_D(d^*d)\|^{1/2}$ for $d\in F$, it suffices that both endpoint expectations tend to zero. At finite atoms this follows from trace-null pure supports. At infinity it follows from inequivalence unless the endpoint matches its peak. Monotonicity after replacing $x^2$ by $x$ and compactness give uniformity.

CHECKED. At a match split off the scalar and move the peak past one letter, exposing a centered coefficient. If no core remains, one transfer across a single letter leaves inequivalent endpoints (cross-excision). Two transfers across two letters leave the same nested peak around a centered coefficient, controlled at the smaller index. A double match on one letter is exactly the excluded pair. Thus all tested words vanish between the chosen nets. Equal states then have unique lifts, and unintended equivalence would contradict cyclicity. Conjugation by $v$ gives the desired join.

## Limits

The reduced product and trace hypotheses matter. The relation by itself gives no vanishing on reduced words. CITED excision and the underlying free product construction were not rebuilt.

## Tried on

- Extension of a scalar field sector (2026-12-22) — ARGUED, untested. First look for two states with identical scalar restriction. Such a pair rules out a unique extension for that restriction even if both restrictions appear in one construction.
- Yang–Mills (2026-12-22) — ARGUED, no direct use. Finite-volume vector states in a full matrix algebra fail the inequivalent-class and no-finite-representation hypotheses.
