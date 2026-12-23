---
name: Two endpoint-preserving swaps and a commutator term
does: Three dominated midpoint laws turn a difference of transport orders into extra conditional variance.
use_when: Two local updates end at the same point and can be reordered by conjugating one increment.
kind: comparison
field: Compact-group probability
status: conditional
checked: Codex derived the conditional inequality and compact-group specialization by hand. Lean checked the square identity, scalar implication and inverse move.
source: Original synthesis in ../transfer-test.md, inspired by https://arxiv.org/html/2610.17090v1 §9.4.1 and §8.4.4, no attribution of this estimate to the papers
found: 2026-12-22
---

## Statement

**CHECKED** by hand. For each pair of endpoints $X,Z$ let $\nu$ be the conditional law of a middle state $Y$. Use any measurable family of subprobability measures on triples $(y_0,y_+,y_-)$ with **each** marginal dominated by $\nu$. Write $D_\pm$ for the integrals of $|f(y_0)-f(y_\pm)|^2$ and $J$ for that of $|f(y_+)-f(y_-)|^2$, all averaged over the true endpoint law. For $f$ square integrable under the middle law,
\[
 16\,\mathbb E\operatorname{Var}(f(Y)\mid X,Z)\ \ge\ 2D_++2D_-+J .
\]
For a stationary random walk on a compact metrizable group with Haar start and independent identically distributed conjugation-invariant, inversion-symmetric increments $a,b$, set $Y=Xa,\ Z=Xab$. Take $y_0=Xa$, $y_+=Xb$, $y_-=Xaba^{-1}$. Then $D_\pm=2B$ for $B=\frac12\mathbb E|f(X)-f(Z)|^2$, giving $A\ge B/2+J/16$ for the [midpoint comparison](bridge-variance.md).

## Why it works

Subtract the true conditional mean at all three arguments and call the values $u,v,w$. The exact difference
\[
 8|u|^2+4|v|^2+4|w|^2-2|u-v|^2-2|u-w|^2-|v-w|^2
 =|2u+v+w|^2
\]
proves the inequality by integration. Independence of the three samples is unnecessary.

For the group walk, the maps on increment pairs $(a,b)\mapsto(b,b^{-1}ab)$ and $(a,b)\mapsto(aba^{-1},a)$ are inverses. They preserve product law by centrality and keep $ab$ fixed. Thus conditioning leaves all three marginals equal. The relative increments from $y_0$ to the other two are $a^{-1}b$ and $ba^{-1}$, each distributed as $ab$ and independent of $y_0$ by the Haar start. The third difference uses $b^{-1}aba^{-1}$, a commutator.

## Limits

If the bridge on the group has Haar density $p$ at fixed endpoints $x,z$, the two moves on $y$ are $F(y)=xy^{-1}z$ and $F^{-1}(y)=zy^{-1}x$. They preserve Haar. Push the common density $\min(p,p\circ F,p\circ F^{-1})$ through the triple $(y,Fy,F^{-1}y)$. This gives domination but can lose nearly all mass. The identities $D_\pm=2B$ need the walk hypotheses. A common conjugation of a class observable does nothing.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open.** Test whether $2D_++2D_-+J\ge (8+16\epsilon)B$ uniformly on physical slice functions for some $\epsilon>0$. First test common mass for a move of the full slice. For independent noninvariant copies it decays exponentially, so a loss of this kind calls for localized moves. The Wilson law is not an independent central walk.
- Abelian walks (2026-12-22) — **CHECKED, failed as intended.** The two reordered midpoints coincide identically. They give exactly the threshold, regardless of any actual gap.
