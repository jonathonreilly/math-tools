---
name: Removing real-zero assumptions by varying a twist
does: Turn a one-sided smoothed prime remainder estimate into a zero-free half-plane.
use_when: A transform can see only differences of zero multiplicities and a pole on the real axis threatens the sign argument.
kind: rigidity
field: Analytic number theory
status: proved
checked: Codex checked the Mellin sign and how the twist quantifier is used. Quadratic zero density is taken from the source.
source: https://arxiv.org/pdf/2612.09198 (1.1)–(1.2), Lemma 3.1 and Proposition 3.2 pp. 9–11
found: 2026-12-22
---

## Statement

**PROVED** (Banks sketches the analytic input of the shorter proof). Let $8\mid q$, $q>0$, $\gcd(d_0,q)=1$, $d_0\equiv7\bmod8$, $1/2<\beta<1$. For primes $d\equiv d_0\bmod q$ let $\chi_d(n)=(n/d)$ and let $\Lambda$ be von Mangoldt's function. Set
$$R_d(x)=\sum_{n\le x,\ n\equiv1\bmod q}\Lambda(n)(1-\chi_d(n))(1/n-1/x)-\log(x)/\varphi(q)-c_d,$$
where $c_d$ makes $R_d(x)\to0$. Suppose for **each** such prime $d$, $R_d(x)\le A_d x^{\beta-1}$ eventually. Then $L(s,\psi)$ has no zero for $\Re s>\beta$, $s\ne1$, for any character $\psi\bmod q$.

## Why it works

**CHECKED** For $\Re s>1$ integration of each kernel against $x^{-s}dx$ from $n$ to infinity gives $n^{-s}/(s(s-1))$. Orthogonality and the logarithmic derivative give the residue of the remainder transform at a zero $\rho$ as the untwisted minus twisted multiplicity divided by $\varphi(q)\rho(1-\rho)$. The subtraction regularizes $1$.

**CITED** For a proposed zero choose a single prime twist avoiding zeros at that point and on the real interval to the right of $\beta$ by the proof's weak zero-density input. Landau's theorem forces a real singularity if the eventually nonnegative difference $A_dx^{\beta-1}-R_d$ has convergence abscissa above $\beta$. There a pole would have negative residue since the transform of $R_d$ has positive residue. This contradicts approach from the right. Holomorphy now excludes the proposed uncancelled complex pole as well.

## Limits

A fixed twist might cancel the desired pole. The selected twist need only work for one candidate at a time. A one-sided estimate neither controls absolute values nor gives this conclusion without residue signs.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct application. A neutral excitation common to every centre twist disappears in all differences. Test a two-level neutral spectrum before trying a transform.
- Automorphic zero-free regions (2026-12-22) — ARGUED. Check simultaneous twist avoidance and sign of all real residues before attempting a remainder estimate.
