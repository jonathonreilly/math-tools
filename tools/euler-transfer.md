---
name: Detecting a circle restriction by index-two transfer
does: Force infinite order of a restricted stable class by detecting an Euler composite upstairs and excluding torsion downstairs.
use_when: An equivariant map has prescribed Euler normalization and a direct nonequivariant invariant is hard to see.
kind: algebraic
field: Equivariant stable homotopy
status: proved
checked: CHECKED by scan author by following both cofiber squares and the torsion argument, without replay of the cited KO calculation.
source: https://arxiv.org/pdf/2612.40427v1 §3.1 p. 9 and §4.1 pp. 16–18, Proposition 4.1 and Corollary 4.2, application pp. 19–20
found: 2026-12-26
---

## Statement

PROVED. Work stably in a complete universe, $G=\mathrm{Pin}(2)=T\cup jT$ in the unit quaternions, $T=S^1$, $H=\mathbb H$ with left action, $D$ the real sign line of $G/T$. Write $S^V$ for one-point compactification, $a_V:S^0\to S^V$ for the zero inclusion. For integers $k\ge1,l>1$, let $\beta:S^{kH}\to S^{lD}$ satisfy $\beta a_{kH}=a_{lD}$. Put $X=S(kH)_+$ (unit sphere plus basepoint), $c:X\to S^0$ collapse. Under the boundary isomorphism, restriction corresponds to $\alpha\in[X,S^{l-1}]^T$. Then
\[
 \operatorname{tr}_T^G(\alpha)=\pm a_{(l-1)D}c.
\]
If a unital equivariant theory with compatible transfers detects this composite and $\widetilde E_T^{l-1}(X)$ is torsion-free, $\alpha$ has infinite order.

## Why it works

PROVED. Complete the Euler square to a map of triangles from $X\to S^0\to S^{kH}$ to $(G/T)_+\wedge S^{(l-1)D}\to S^{(l-1)D}\to S^{lD}$. Restricting to the circle turns the first lower map into a fold. Its boundary projects with degrees $1,-1$. The two adjacent obstruction groups $[S^i,S^l]^T$, $i=0,1$, vanish. Thus the identity-coset projection of the first vertical map is $\pm\alpha$. Folding it back is transfer and the left square fixes the answer.

CHECKED. A zero image downstairs transfers to zero, so detection forces a nonzero element in a torsion-free group. For $4\mid k$, $l=2k+3$, the degree $2k+2$ is 2 modulo 8, giving $KO^2(\mathbb CP^{2k-1})$ downstairs. The paper kills the candidate torsion via $Sq^2(x^{4j+1})=x^{4j+2}$.

## Limits

CITED. Nonzero equivariant KO detection in the application uses Hopkins–Lin–Shi–Xu. The conversion to ordinary Seiberg–Witten invariants and the simple-type input were not independently checked. Detection upstairs alone allows torsion.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No spectral estimate seen from the Euler normalization.
- Spin 11/8 conjecture, PROVED application with CITED inputs, §4.3. At $b_1=0$, form $2k(-E_8)\oplus lH_{\rm hyp}$ with $k\equiv4\bmod8$, equality $l=2k+3$ would force a nonzero invariant in dimension $2k-4>0$. Simple type rules this out. Further improvement requires a detector surviving at higher $l$ or additional geometric input.
