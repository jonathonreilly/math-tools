---
name: Transport of a radial covariance deficit
does: Preserves a negative rank-one correction when averaging inverse curvature across a Gaussian convolution.
use_when: A length constraint stiffens one direction but its axis rotates with the intermediate field.
kind: multiscale
field: Critical spin glasses and convexity
status: proved
checked: Codex checked the matrix identity, localized Fisher test and ideal scale denominator by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-mixing-in-the-Sherrington-Kirkpatrick-model-September-25-2026/paper.pdf §16, upper and lower covariance transport and regeneration, overview §4
found: 2026-12-22
---

## Statement

**PROVED** in the cap induction. **CHECKED** the following exact form of its local step. Set $V_c(h)=\log\int e^{V(y)}\,N(h,\Delta)(dy)$ for positive definite $\Delta$, $V\in C^2$, and let $Y$ have the normalized integrand law. Assume $M=\Delta^{-1}-V''\succeq\epsilon I$, $\epsilon>0$. Take constant symmetric $R$ with $C_0=(\Delta^{-1}-R)^{-1}\succ0$, $p>0$, $S=C_0/p^2$, $D=p^2(V''-R)$. Then
\[
 V_c''=\Delta^{-1}\operatorname{Cov}(Y)\Delta^{-1}-\Delta^{-1},
 \quad\operatorname{Cov}(Y)\preceq C_0+p^{-2}C_0 E[\mathcal F_S(D)] C_0,\quad
 \mathcal F_S(D)=D(I-SD)^{-1}.
\]
If $D\preceq B-d ee^T$ with $d>0$, $\|e\|=1$ and $I-S^{1/2}BS^{1/2}\succ0$, one can replace the integrand in this upper bound by
\[
 \mathcal F_S(B)-\frac{vv^T}{d^{-1}+e^TS(I-BS)^{-1}e},\qquad v=(I-BS)^{-1}e.
\]
$B,e$ may depend on $Y$. Require integrability when separating terms. For any compactly supported smooth cutoff $\chi$ and vectors $w,t$,
\[
 \operatorname{Var}(w^TY)\ge 2E[\chi]w^Tt-E[\chi^2t^TMt]-E[(t^T\nabla\chi)^2].
\]

## Why it works

**CITED** Brascamp–Lieb gives $\operatorname{Cov}(Y)\preceq E M^{-1}$. **CHECKED.** Conjugate the inverse by $S^{1/2}$ to see order preservation, then use the rank-one inverse formula *inside* the expectation. For the lower bound subtract $\chi t^T(-\nabla\log\rho)-t^T\nabla\chi$ from the centered linear test and expand its squared norm by parts, where $\rho$ is the density of $Y$. The derivative cost is confined to the cutoff region.

For $B=0$, $e=m/\|m\|$ with $m\ne0$, the subtracted average dominates $(Em)(Em)^T/E[\|m\|^2/d+m^TSm]$ by scalar Cauchy–Schwarz in each direction. At scale ratio $x=c/p$ the ideal cap moments give denominator contributions $x/d$, $1-x^2$, $2(1-x)^2$ after division by $x^{-2}\|Em\|^2$. The reciprocal tends to $1/3$ as $x\downarrow0$ for fixed $d$. This is how a deficit can regenerate.

## Limits

The ideal denominator uses the paper's shell and spectral trace inputs. Without a preferred mean the displayed rank bound can vanish. The source extends the potential off an annulus before using the global upper inequality. I did not check the full extension, change of measure or initialization. A local lower curvature bound alone does not license the global upper inequality.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open.** Test an invariant blocked curvature variable with a Gaussian observation on its real coordinates. Compute the deficit after conditioning on the coarse direction, including the transverse block. Zero conditional mean or a loss growing like the number of fine links kills this version. Compare with abelian data before drawing a spectral conclusion.
