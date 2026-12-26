---
name: Two-slot Frobenius incompatibility
does: A finite jet witness and one movable test contradict each other by forcing incompatible orders on a determinant.
use_when: An auxiliary projective line interpolates between two line-bundle weights and scalar orders are small at a different point.
kind: computation-to-proof
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for the coefficient projection, endpoint interpolation and determinant losses
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-characteristic-zero-September-24-2026/build/sections/frobenius.tex#L30-L86 (finite-data theorem) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-characteristic-zero-September-24-2026/build/sections/frobenius.tex#L131-L554 (rank and determinant proof) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fourfold-nonvanishing-by-minimal-metrics-and-moving-jets-September-27-2026/build/sections/finite-inputs.tex#L157-L300 (fourfold specialization)
found: 2026-12-26
---

## Statement

**PROVED in 034.04, CITED in 034.06.** Take a smooth connected complex projective \(n\)-fold \(W,\ n\ge2\), rational Cartier \(L,H\) with \(H\) ample, integral Cartier \(S\), positive integer \(q\), real \(r>1,\epsilon>0\). Suppose
\[
 H^n\le(2\epsilon)^n,\quad K_WH^{n-1}\le2H^n/r,\quad
 (2L+qS)H^{n-1}\le4H^n,\quad (14\epsilon)^n<1/4,\quad80\epsilon<3/4.
\]
The following three data cannot coexist.

1. A smooth integral complete-intersection flag in classes \(l_iH\) for positive integers \(l_i\), ending in \(C\) with \(\mu_{\min}(\Omega_W^1|_C)\ge0\).
2. On \(Z=\mathbb P(\mathcal O(S)_1\oplus\mathcal O(S)_2)\) over \(W^2\), let \(\xi\) be tautological with direct image the given sum. Finitely many sections of \(k_0(L_1+L_2+q\xi)\), \(k_0>0\) integral with \(k_0L\) Cartier, span ordinary jets through \((2n+2)k_0\) at a point off both coordinate sections.
3. On the blowup \(\pi\) at any \(x\in W\), exceptional \(J\), a class \(\gamma=f_*(A_1\cdots A_{n-1})\) from a fixed birational morphism to the blowup from a smooth integral projective variety, with \(A_i\) ample integral Cartier, \(J\gamma>0\) and \(\pi^*(L+K_W/2+\lambda S)\gamma\le40\epsilon J\gamma\) for \(\lambda=0,q\).

## Why it works

**PROVED.** Spread the finite data and take large characteristic \(p\). Fill the bounded remainders of \(p\) modulo \(k_0\) by a fixed ample twist, giving \(B_p=pL+O(1)\) with a finite list of errors. Products of jets span the quotient by all parameter \(p\)-th powers. Over the base thick point algebra \(A\) the extra variable gives \(A[z]/(z^p-z_0^p)\). Extract the coefficient of \(1\) in the power basis. Only weights divisible by \(p\) survive, multiplied by nonzero scalars. Projection formula now gives generic rank \(R=p^{2n}\) for the columns from
\(H^0(B_p+paS)\otimes H^0(B_p+p(q-a)S)\), \(0\le a\le q\), in \((F_*\mathcal O(B_p))^{\boxtimes2}\) after the appropriate source twists.

On the Frobenius fibre product both \(pS\) twists coincide. The diagonal filtration gives truncated symmetric powers of \(\Omega_W^1\) tensored by \(2B_p+pqS\). The slope and flag estimate bounds diagonal rank by \(R(7^nH^n+O(p^{-1}))<R/4\). Thus a nonzero maximal minor vanishes to order at least \(3R/4\) at \((x',x')\), prime denoting Frobenius twist.

## Limits

**CHECKED.** The monic relation gives a free basis even over nonreduced \(A\). A slot determinant divided numerically by \(R\) has class \(B_p/p+(p-1)K_W/(2p)+\bar a S\) with \(0\le\bar a\le q\). Affinity extends the two endpoint tests and the strict transform bounds order by \(R(40\epsilon+O(p^{-1}))\) per slot. Adapt bases to vanishing orders to rule out cancellation of leading tensors. Summing gives \(<3R/4\). The fixed movable representative must survive specialization. No specialization of a full cone is needed. I did not verify all spreading or construction of the geometric witnesses.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No viable transfer. An auxiliary weight decomposition exists for characters, but exact projection by \(p\)-th powers uses positive characteristic and the rank discrepancy only controls vanishing at one point.
- **PROVED · Nonvanishing (2026-12-26).** The fourfold application uses \(n=4\), jets through \(10k_0\), and \(S\) pulled back from a Cartier multiple of the minimal canonical divisor. Its movable witness is fixed before specializing.
