---
name: Two-sided moment subtraction for a cut kernel
does: Factor a local operator defect into two thin kernel errors whose low moments can be subtracted before estimating.
use_when: Direct continuation across a diagonal could add an unknown contact distribution.
kind: bound
field: Elliptic inverse problems
status: proved
checked: CHECKED here, signs, Taylor cancellation and coefficient extraction by hand. The compact-chart bound is a specialization.
source: https://arxiv.org/pdf/2612.32591v1 §§1.4, 4.1–4.4 pp. 7–8 and 16–19, especially (4.3), (4.9)–(4.10)
found: 2026-12-22
---

## Statement

PROVED algebra in Lemmas 4.1 and 4.3. Here is the first-jet version with explicit sufficient analytic hypotheses. Use coordinate measure and the bilinear transpose. Let $A_1,A_2$ be smooth differential operators of order at most two, $B$ a local differential operator of order at most two, $G$ a right inverse of $A_1$ on the required compact inputs. For an operator $K$ set
\[
 R_1=A_1K,\quad R_2=KA_2-GB.
\]
Assume compositions act distributionally on the tests, with compact support or cutoffs equal to one on the error supports. Suppose $R_1^t,R_2$ kill constants and respectively satisfy $R_1^t V_1=V_1-V_2,\ R_2U_2=U_2-U_1$ on coordinate tuples with $dV_1,dU_2$ invertible. Choose vector fields $S,T$ with $SV_1=V_2-V_1$, $TU_2=U_2-U_1$. Set $E=B+A_1T+S^tA_2$.

For smooth tests $F,\phi$ write $I_y^V\phi(x)=\phi(y)+d\phi_y(dV_1(y))^{-1}(V_1(x)-V_1(y))$ and define $I_x^UF(y)$ analogously using $U_2$. Then
\[
\langle EF,\phi\rangle=
 \langle R_1,(A_2F)(y)(\phi(x)-I_y^V\phi(x))\rangle
 -\langle R_2,(A_1^t\phi)(x)(F(y)-I_x^UF(y))\rangle .
\]
CHECKED if errors are finite measures supported at distance at most $r$ on a fixed convex compact chart, with bounded second derivatives and inverse Jacobians for the coordinates, this costs at most $Cr^2(\|R_1\|_{\rm TV}+\|R_2\|_{\rm TV})\|\phi\|_{C^2}\|F\|_{C^2}$. The constant also depends on coefficient bounds for $A_2,A_1^t$.

## Why it works

CHECKED $R_1A_2-A_1R_2=B$. Add the corrections to obtain $E=(R_1+S^t)A_2-A_1(R_2-T)$. The modified errors kill the interpolants, whose coefficients depend only on the other variable. The fields then disappear because first jets of the remainders vanish on the diagonal. For $E=\sum e_\gamma\partial^\gamma$, testing on $(x-z)^\gamma$ at output $z$ extracts $\gamma! e_\gamma(z)$ by polynomial expansion, including for distributional coefficients.

## Limits

The gain concerns $E$. Recovering $B$ requires controlling the corrections. The paper obtains moments by unique continuation and bounds actual commutator distributions using a product-space multiplier, integration by parts and an annular estimate. The finite-measure bound above cannot replace those estimates. I did not verify the continuation, weighted inequalities or the global gauge reconstruction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED try a paired seam difference whose two defects kill low modes exactly. Test the constant mode first. A single missing bond changes a local weight even on constants unless normalization is restored. A successful version must retain that normalization in the trace and beat the number of seam terms. Open.
- Calderón with rough coefficients (2026-12-22) — ARGUED check if harmonic coordinate jets remain invertible with a uniform Taylor remainder. Merely having weak solutions does not suffice.
