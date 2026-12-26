---
name: Alternating boundary control for Sturmian trace maps
does: Construct one piecewise algebraic tangent cone for all positive continued-fraction digits.
use_when: Two shears preserve a cubic surface and can each fix one cone boundary while moving the other strictly.
kind: rigidity
field: Dynamical systems
status: proved
checked: Codex checked the central sign criterion. Lean checked the factorizations and SU(2) sign in work/Checks.lean. The full polynomial case list was not replayed.
source: https://arxiv.org/pdf/2612.41141v1 Theorems 1.2 and 3.1, §§2–3, Appendices B–C, PDF pp. 42–57
found: 2026-12-26
---

## Statement

PROVED. Let $P=x^2+y^2+z^2-xyz-4$, $S=\{P=\lambda^2\}$ for $\lambda>0$ and $R=\{p\in S:|x|\le2\ \text{or}\ |y|\le2\}$. Write $P_i$ for the three partial derivatives and $\epsilon_u=\operatorname{sgn}u$ where used. Set $F_y(x,y,z)=(z,y,yz-x)$, $H(x,y,z)=(y,x,z)$, $T_a=H\circ F_y^a$ for integers $a\ge1$. On tangent vectors use the following strict inequalities as the cone $C$ (products evaluate both forms on the same vector).

- For $|x|,|y|\le2$, use $dx\,dy/P_3>0$ for every $z$.
- For $|x|>2$, $|y|\le2$, $|z|\le2$, use $(dy-\epsilon_x dz)dy>0$.
- For $|x|,|z|>2$, $|y|\le2$, use $(-\epsilon_xP_2dx+\epsilon_z(P_2+\epsilon_xP_3)dz)dy>0$.
- For $|y|>2$, $|x|\le2$, exchange $x,y$ and $P_1,P_2$ in the preceding two cases.

This continuous field satisfies $(DT_a(p))^{-1}C_{T_ap}\subset C_p$ when both points belong to $R$. For $T_bT_a$ with positive digits and both endpoints in $R$, the inclusion also puts the projective boundary strictly inside.

## Why it works

PROVED. Factor two steps as $F_x^b F_y^a$, $F_x=H F_y H$. On the $y$ strip use $dy=0$ as one boundary. Normalize a vector on the other by $dy(v)=1$. Check the oriented determinant of the new boundary vector and the transported one, then use the swap symmetry for the other strip. Alternation supplies strictness at both ends. The hard pieces reduce to polynomial sign checks with shifted powers and Bernstein coefficients.

CHECKED. In the central cube
\[
P_1P_2P_3=(x^2-4)(y^2-4)(z^2-4)+2P(xyz-8)<0.
\]
Equality would require $xyz=8$, hence $P=0$. In the same strip with $|z|>2$, $|2z|>|xy|$. Thus the first formula never divides by zero. For transition (e) in Appendix C.5 the pairing expands to $-yP_3-2P_1-(yP_2-xP_1)=(x-2)(y^2+2x)>0$ on $x>2$. [Lean](../work/2026-12-25/b14/Checks.lean) checks both polynomial identities, invariance of $P$ under $F_y$, and the quaternion polynomial and order argument below. Identifying the trace coordinates with unit quaternions is a hand step.

## Limits

The paper uses computer algebra for some sign expansions. I did not verify all regions or the extension to a neighborhood. Strict projective inclusion by itself gives no numerical rate uniform in all parameters. In particular the zero level is excluded.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED, failed for direct transport. With $x=\operatorname{tr}A,y=\operatorname{tr}B,z=\operatorname{tr}(AB)$ for SU(2), the trace identity gives $P=\operatorname{tr}(ABA^{-1}B^{-1})-2\le0$. Equivalently for unit quaternions with imaginary parts $u,v$, $P=-4|u\times v|^2$. Noncommutation moves in precisely the excluded direction.
- Sturmian spectral self-similarity at arbitrary frequency (2026-12-26) — ARGUED, open. Test quantitative projective contraction along unbounded digit sequences before using bounded-type arguments.
