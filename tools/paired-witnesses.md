---
name: Two simultaneous witnesses from a truncated inverse
does: Force two large factors at a common frequency and restrict their lengths using reflection of just one factor.
use_when: A putative zero suppresses an inverse product whose short convolution is exactly the identity.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the normalized extraction, reflection loss and a separate kernel-checked polynomial identity at the endpoint. The Hecke bounds and moment inductions were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/paper.pdf (§8 simultaneous witnesses and §20 endpoint certificate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/build/paper.tex#L15920-L16075) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/build/paper.tex#L4500-L4685
found: 2026-12-26
---

## Statement

**PROVED** The following is the quantitative extraction step with the analytic inputs exposed. Let \(U>1,\ 1\le t\le3/2,\ \delta\ge1/50,\ \epsilon,\eta\ge0\). Suppose at most \(K\ge1\) pairs \(r,m\ge0\) satisfy \(r\le t+\eta,\ r+m\ge t-\eta\) in the expansion below. For each pair a finite complex measure \(\mu_{rm}\) of variation at most \(C>0\) integrates bounded continuous factors on a common compact frequency interval. Assume
\[
\left|\sum_{r,m} U^{-\delta(r+m)/2}\int M_r(\nu)S_m(\nu)\,d\mu_{rm}(\nu)\right|\ge c>0,
\quad |M_r|^2\le U^{\delta r+\epsilon},\quad
|S_m|^2\le U^{\delta\min(m,1-m)+\epsilon}.
\]
For one pair and **one** frequency, with \(b=2\log_U(KC/c)\), the product squared is at least \(U^{\delta(r+m)-b}\), and the individual squares are at least \(U^{\delta r-b-\epsilon},U^{\delta m-b-\epsilon}\). Moreover \(m\le1/2+(b+2\epsilon)/(2\delta)\) and \(r\ge t-\eta-m\). This form makes the implicit constants in the paper's extraction explicit.

## Why it works

At a zero, smoothing the product of an L-function with its Möbius inverse cut at \(U^t\) permits a contour shift with zero residue. Short convolution leaves just the unit. Hence the long part must cancel a quantity near 1. Dyadic splitting costs \(O(\log^2 U)\) pairs. Fourier inversion of the **product** cutoff in log coordinates gives the same frequency in both factors. For lengths \(D=U^r,N=U^m\), center by dividing the two sums by \(\sqrt D,\sqrt N\) respectively. The remaining power at real part \(\sigma\) is \((DN)^{1/2-\sigma}\).

**CHECKED** Take the supremum inside the sum of absolute integrals. Divide its lower bound by each opposite upper bound. Comparing the two upper bounds together to the product costs exactly \(2\delta(m-1/2)_+\le b+2\epsilon\). The paper counts the resulting rows with inverse second moments and plain fourth moments.

## Limits

The extraction needs a common twist and control of the discarded frequencies. Without the reflected exponent there is no upper limit on \(m\). A large product of two separate suprema gives no shared witness. Losses must stay below the final margin.

**CHECKED** For the later optimized exponent put \(y=1/2-x\in[0,1/2],\ d=\delta\in[0,5/6]\), \(J=(185+170y+(-138+12y+96y^2)d)/108\). Then \(0<J\le5/2\) by its linear endpoints in \(d\). Substitution in the paper's exponent at the crossing gives \(P=10368J(-E_*)=216J(1+(3+8y)d)-78(5-6d)d(7+18y+8y^2)\). In [Endpoint.lean](../work/openai/b34/Endpoint.lean) a different square gives \(51AP-147A\ge0\) for \(A=51+131y+94y^2+32y^3>0\). Lean checks the identity over the rationals, extending by continuity. All residual coefficients are positive, so \(P\ge49/17\) and \(-E_*\ge49/440640\). This certifies only the final polynomial estimate.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), open as a diagnostic. On a fixed spatial torus use positive transfer powers at complementary times to locate one energy band carrying both halves of an excessive trace. First test whether the two band bounds come from independent information and control multiplicity. A free tower saturates both if both bounds are just positivity. See coverage for a quantitative test.
- **ARGUED** Riemann hypothesis, open. As the target approaches the critical line the lower bound on \(\delta\) disappears. A new loss estimate is needed before extrapolating.
