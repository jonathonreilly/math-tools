---
name: A hard constraint from weak pressure convergence
does: Turn weak convergence of a singular penalty into operator-norm convergence of the observed inverse.
use_when: The penalty is large in an unknown moving region and one needs boundary data to run a spectral argument.
kind: comparison
field: Singular elliptic limits
status: proved
checked: CHECKED by Codex by testing weakly varying loads, estimating the squared-density error and verifying the cutoff cost. Profile construction and spectral exclusions not verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf §3.2–4 and §4.3, constrained inverse and interface lemmas
found: 2026-12-22
---

## Statement

**PROVED** In a ball of radius $B>R>0$ in $\mathbb R^{12}$ fix one spherical harmonic. Let $E$ be the $H^1$ space of complex pairs $X=(f,g)$ in this harmonic, and $jX=(X,X(B))\in L^2\oplus\mathbb C^2$, using radial amplitudes at $B$. For $a\downarrow0$ assume radial coefficients with

- $0<c\le\mu_a\le C$, $\mu_a\to\mu_0$ uniformly,
- $0\le P_a\le C$, $P_a\rightharpoonup^* b{\bf1}_{r<R}$ in $L^\infty$, $b>0$,
- $\sup_{R+\epsilon\le r\le B}P_a/a\to0$ for every $0<\epsilon<B-R$.

Given a continuous conjugate-linear load $F\in E'$, solve for $X=T_a F$ by testing all $\Theta\in E$ in

$$
 \int \mu_a\big(\nabla\Theta^*\nabla X+\Theta^*X+
       (P_a/a)\overline{\Theta_f} f\big)\,dy=F(\Theta).
$$

Let $T_0$ use $\mu_0$, omit the penalty, and restrict **both** unknowns and tests to $E_0=\{X\in E:f=0\text{ a.e. on }r<R\}$. Then
$\|jT_a-jT_0\|_{E'\to L^2\oplus\mathbb C^2}\to0$.

## Why it works

**PROVED** Take bounded $F_a\rightharpoonup F$. Coercivity bounds $X_a$ in $E$ and yields $\int P_a|f_a|^2\le C'a$. Rellich compactness and the finite-dimensional trace give strong convergence along a subsequence after $j$.

**CHECKED** The error in replacing the density by its limit is bounded by $C\|f_a-f\|_2(\|f_a\|_2+\|f\|_2)$. Weak-star convergence then forces $f=0$ in the core. No pointwise pressure lower bound near the interface enters. Test first with $\Theta_f$ supported away from the core. This is dense among admissible tests because the zero inner trace implies

$$
 \epsilon^{-2}\int_R^{R+2\epsilon}|\Theta_f|^2\,dr
 \le 4\int_R^{R+2\epsilon}|\partial_r\Theta_f|^2\,dr\to0 .
$$

Radial volume factors are comparable there. This pays for the cutoff derivative. Uniqueness identifies the limit. Since $jT_0$ is compact too, any sequence of unit loads witnessing failure of norm convergence gives a contradiction after weak extraction.

## Limits

**CHECKED** This proves convergence after $j$, with fixed angular degree. It gives neither convergence in the full energy operator norm nor a zero exterior normal derivative for $f$ at $R$. A nonvanishing residual potential outside the core changes the limit even if $P_a\rightharpoonup^* b{\bf1}_{r<R}$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** A steep constraint on unwanted fluctuations would need compactness for the measured part of the inverse. Test with unit loads in an increasing sequence of disjoint frequency shells. If their measured outputs stay separated, this proof cannot give cutoff-uniform convergence. No such pressure model has been identified here.
