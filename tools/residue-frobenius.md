---
name: Genus from the tame part of a residue equation
does: Compute the geometric genus of a wild-looking component using three tame branch counts.
use_when: A residue relation on a rational component has one simple zero and a power divisible by the characteristic.
kind: algebraic
field: Arithmetic surfaces
status: proved
checked: Codex by hand, extension degrees and the three ramification contributions
source: https://arxiv.org/pdf/2612.40692v1, §2, Prop. 2.5 and eq. (2.11), pp. 10–11
found: 2026-12-26
---

## Statement

PROVED in the modular case. CHECKED in the following generality. Let k be algebraically closed of characteristic p>0, a≥0 an integer, n≥1 prime to p, d=np^a. For
$$Y^d=X(X-1)^{p-1}$$
the function field k(X,Y) has separable degree n and inseparable degree p^a over k(X). Its smooth projective curve has genus (n−gcd(n,p−1))/2. In the paper n=(p+1)/w_j with gcd(n,p−1)=2 and a=r−2. If this relation is found inside a residue field, equality follows when the degree budget over k(X) is at most d.

## Why it works

CHECKED. At X=0 the equation is Eisenstein. Set V=Y^(p^a). Applying the same argument gives [k(X,V):k(X)]=n. The intermediate field contains k(X,Y)^(p^a) and both have index p^a by the one-variable p-basis formula (CITED). Frobenius twisting preserves geometric genus. On the tame curve the three orders are 1,p−1,−p. They give 1,gcd(n,p−1),1 points respectively and contributions n minus each count to Riemann–Hurwitz. This yields the formula even at n=1.

## Limits

One must first obtain the residue relation, including its unit class. A genus computation on a normalization says nothing about embedded intersections or reducedness of the model. Prop. 2.6 supplies a useful warning. I did not check the global model, contractions or height asymptotics.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No application seen. The Frobenius argument requires positive characteristic and a one-variable function field. Untested.
