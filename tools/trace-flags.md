---
name: Lifting a nonzero Cartier trace through a Taylor flag
does: Correct a relative trace by explicit powers of normal parameters to recover its exact initial and valuation.
use_when: A residue-field calculation must survive one or more changes to associated graded fields.
kind: algebraic
field: Positive characteristic geometry
status: proved
checked: CHECKED by Codex by exponent extraction in a logarithmic basis
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-klt-complements-for-Fano-contractions-September-25-2026/build/sections/trace-lifting.tex#L88-L153 (§ on survival of initials) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-klt-complements-for-Fano-contractions-September-25-2026/build/sections/trace-lifting.tex#L222-L301 (§ on Taylor flags)
found: 2026-12-26
---

## Statement

**PROVED.** Let $K$ have characteristic $p$, $P=p^l$, $l\ge1$, $n\mid p-1$, $n>0$. For a monomial valuation $w$ assume $x$ is a $p$-basis and its initials form one for the fraction field of the associated graded ring. Thus monomials $x^\alpha$, $0\le\alpha_i<P$, are a basis over $K^P$, also after taking initials. For nonzero $f$ define the log-form trace $C_f(G)=c_0$ by
$$G f^{(P-1)/n}=\sum c_\alpha^P x^\alpha.$$
For $G\ne0$,
$$w(C_fG)\ge [w(G)+(P-1)w(f)/n]/P.$$
Equality holds exactly when $C_{\bar f}(\bar G)\ne0$, and this is then the initial of $C_fG$. Bars denote initials and $w(0)=+\infty$.

For a lexicographic Taylor flag with normal parameters $u_1,\ldots,u_r$ and remaining residue coordinates satisfying these same basis hypotheses, suppose $\bar f=\prod\bar u_i^{-n} f_0$, $\bar H=H_0$ in the residue field, $C_{f_0}(H_0)\ne0$, and $\bar B=c\bar u^{Pa}$ for $a\in\mathbb Z^r$, $c$ a nonzero perfect-field scalar. Then
$$\operatorname{in} C_f(BH\prod u_i^{P-1})=c^{1/P}\bar u^a C_{f_0}(H_0).$$

## Why it works

**CHECKED.** Least terms in different exponent classes cannot cancel by the initial basis condition. The zero class either survives at the minimum or has strictly greater value. Each flag power cancels $-n(P-1)/n$, so the normal factor is a perfect $P$th power and the zero-class extraction reduces to the residue calculation. With $n=1$, $f=u^{-1}$ and $G=1$ the uncorrected trace vanishes, while $G=u^{P-1}$ gives one.

## Limits

Mere nonzero actual output gives no equality. Apply the flag calculation first, then lift through the original valuation. Reduction retaining both bases and the paper's geometric production of a nonzero relative trace were not checked.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No use identified for real positive transfer kernels. Reduction modulo a prime would discard their order structure.
