---
name: Realizing a twisted Kummer class by prescribing a Tate parameter
does: Make an isogeny-killed elliptic torsor trivial in an abelian surface by solving for the auxiliary curve and point together.
use_when: The kernel is a trivial or quadratic twist of the fifth roots of unity and a positive-rank companion is unavailable.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by hand for the norm adjustment, pairing evaluation, gluing sign and a correction to Prop. 4.3. Lean checked the example and weights.
source: https://doi.org/10.5281/zenodo.25656990 §§2–3, pp. 3–6, eqs. (3)–(6). Qualification in §4.3, p. 8
found: 2026-12-26
---

## Statement

PROVED for the following subcase of Theorem 1.1. Let K be a number field, \(\phi:E\to E'\) a K-isogeny of degree 5 with kernel isomorphic to \(\mu_5(\chi)\), \(\chi^2=1\). For each \(\sigma\in\ker(H^1(K,E)\to H^1(K,E'))\) there is a closed immersion of E into an abelian surface A over K killing σ on cohomology. No local solubility is required. Lift σ to the kernel cohomology. Over the splitting field L of χ represent that lift by \([c]\in L^\times/L^{\times5}\).

## Why it works

PROVED. Use \(F'_t:y^2+(1-t)xy-ty=x^3-tx^2\), \(t^5(t^2-11t-1)\ne0\), quotient by \(T=(0,0)\) and take the dual isogeny back to \(F'_t\). The pairing is \(f=y^2(y-tx)/(x-t)^2\), of divisor \(5(T)-5(O)\). Its pullback is a fifth power after fixing the leading term at O. Translation of that root identifies the dual kernel with \(\mu_5\). Thus [f(P)] represents the connecting class. For trivial χ take \(t=cm^5,\ P=(0,t)\), avoiding singular t.

For quadratic χ with involution τ, \(Nc=m^5\). CHECKED shortcut. Replace c by \(c/(c/m^2)^5\) to get norm one. Choose \(z\in L^\times,\ \lambda=Nz,\ u=cz^5/\lambda^2,\ \eta=(u+\lambda)/(u+1)\). Set
\[
 x=-\lambda,\quad y=\lambda^2/(1-\eta),\quad t=x+\lambda^2/N(1-\eta).
\]
Avoid \(\lambda=1,u=-1\) and singular t. Varying z in K avoids the finite exceptional values since then \(u=cz\) and t has leading term \(-z^2\) at zero. CHECKED. \(Nu=N\eta=\lambda\), \(Ny=x^2(t-x)\) and \(\operatorname{Tr} y=(x+1)t-x\), so τP=−P. Substitution yields \(f(P)=\lambda^2\eta(1-\tau\eta)/(1-\eta)=cz^5\). Twist the dual pair by χ, obtaining \(G\to G'\) with P rational. Restriction is injective on 5-torsion by corestriction. For the resulting identification α of kernels put \(A=(E\times G)/\{(v,-\alpha v)\}\). Lifting P in G gives differences \((0,\alpha v)=(v,0)\) in A, which kills σ.

## Limits

This card excludes order-four χ. CHECKED correction on PDF p. 8. In (11) take \(T=(1,c_0,1,1,-1,0)\), \(\nu^5=c_0\). All five quadrics vanish. Scaling \(T_k\) by \(\nu^{-k}\) for k=2,…,5 gives \(Q_1\) at coefficient 1 equal to \(\nu^{-3}-\nu^{-4}\), generally nonzero. For example \(c_0=32,\nu=2,\rho=1/2\) satisfies (8) for the zero class and gives \(\zeta=32^3/2^{15}=1\). Clearing coordinates by 32 gives \(Q_1=64\). Use \(\nu^{k-1}\) instead. The five transformed quadrics at coefficient 1 are the old ones times \(1,\nu^2,\nu^3,\nu,\nu^4\). The integer substitutions and exponent table are kernel-checked in work/Scaling.lean. This repairs only that map. I did not verify the quartic descent or its smoothness computation. Also a fifth root is unique only after normalization when the field has fifth roots of unity.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no Yang–Mills use seen. For Mazur’s visibility question at higher primes, first check whether the modular parameter space still has a rational family with a freely prescribed evaluation. Positive genus can obstruct this step.
