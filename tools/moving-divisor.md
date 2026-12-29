---
name: Descending additive actions through an affine modification
does: Turn a positive-degree invariant upstairs into a derivation of nonpositive weight with a short orbit downstairs.
use_when: The centre becomes principal on a line bundle but the additive action may move the exceptional parameter.
kind: algebraic
field: Affine algebraic geometry
status: proved
checked: Codex checked the homogeneous pieces, the two order drops and the principalization identity by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-explicit-failure-of-complex-affine-space-cancellation-September-23-2026/paper.pdf §§3–5, especially §5 case 2 and https://github.com/openai/math/blob/25d68c071b/preprints/A-stable-coordinate-that-is-not-a-coordinate-in-four-variables-October-5-2026/stable-coordinate-four-variables.pdf §§3–4 for the fixed-parameter case
found: 2026-12-26
---

## Statement

**PROVED** (the extraction in 047 §5, with the coefficient ring left arbitrary). Let $C$ be an integral finitely generated $\mathbb C$-algebra with integer weights. Fix $0\ne v\in C$ of weight 2. In
\[
 T=C[t,V]/(t^2V-v)\subset C[t,t^{-1}]
\]
give $(C,t,V)$ degrees $(0,-1,2)$ and $t,V$ weights $0,2$. Let $D\ne0$ be a locally nilpotent derivation of degree shift $j$ and weight shift zero. Local nilpotence means each element dies under sufficiently many iterates. Suppose $\ker D$ contains a nonzero homogeneous element of positive degree. Then $C$ has a nonzero locally nilpotent derivation $E$ of weight shift $q\le0$ with $E^2v=0$.

* If $Dt=0$, one gets $q=0,\ Ev=0$.
* Otherwise $j=2l+1$ for $l\ge0$, $q=-2(l+1)$ and $Ev\ne0$.

## Why it works

**CHECKED.** Reducing $t^2V$ gives pieces $T_{-r}=t^rC$ for $r>0$, $T_{2l}=V^lC$ and $T_{2l+1}=tV^{l+1}C$ for $l\ge0$. The Laurent embedding follows by reducing a multiple of the relation modulo $t$ to check saturation. The degree $\nu(f)$ in the flow parameter of $\exp(sD)f$ adds on nonzero products. Thus the positive invariant forces $DV=0$. If $Dt=0$, localize and set $E=t^jD|_C$. Iteration commutes with the multiplier.

If $Dt\ne0$, its order is $m-1$ for $m=\nu(t)>0$. It cannot be divisible by $t$. This forces $j-1$ even and nonnegative. Write
\[
 Dr=tV^{l+1}Er\quad(r\in C).
\]
Cancellation gives the product rule. Each nonzero $Er$ has order $\nu(r)-m-1$, proving local nilpotence even though the multiplier moves. Since $Dv=2tV Dt\ne0$ and $\nu(v)=2m$, two drops would give order $-2$.

**PROVED — Getting to this presentation.** For the quadric $B=\mathbb C[x,y,z,u]/(xy-z(z+1))$ take $h=x-u^3$, $s=y-xh$, $I=(h-s^2,z-sx)$. Pull $G=B[t,I/t^2]$ back along
\[
 C=\mathbb C[a,d,b,c,u]/(ac-bd-1),\quad(x,y,z)=(ab,dc,db).
\]
Weights are $(1,1,-1,-1,0)$. This is a punctured line bundle, trivialized by $a$ on $z+1\ne0$ and $d$ on $z\ne0$. With $v=a^2h-d^2$, the two generators become $(c^2-b^2h)v,b^2v$. **CHECKED.** Their coefficients generate 1 because modulo $b^2$, $ac=1+bd$ is a unit. Flat base change gives $T$. The same computation works for $h=x+u^2$ in 049.

**PROVED.** Lift the additive action on the smooth $\operatorname{Spec}G$ to this pulled-back bundle. Picard invariance under adjoining the action parameter identifies the pullbacks by action and projection. Normalize at zero. Ratios are polynomial units over a domain, hence parameter independent. This proves the cocycle and uniqueness, so conjugating by degree scaling preserves the required shift. In 047 §3 polynomiality would give a positive-degree coordinate and a partial derivative in another coordinate. Taking its highest filtration shift preserves local nilpotence and kills the leading form of that coordinate. Exact weighted representatives are essential here.

## Limits

An arbitrary action need not preserve $C$. The proof uses both gradings, characteristic zero and the positive invariant. For $tV=v$ the moving case has a different order drop. In 049 the distinguished coordinate is fixed from the outset and one descends after inverting $t$. **CITED.** I did not rebuild the divisor theory behind Picard invariance. See [orbit rigidity](orbit-rigidity.md) for the final obstruction.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. An algebraic action on the complexified group need not act on the compact integration cycle.
- Zariski cancellation for complex affine three-space (2026-12-26) — **ARGUED, open.** Seek a smooth graded threefold with this pullback and an independently rigid $v$. A nonpositive-weight translation with $E^2v=0$ immediately defeats this obstruction.
