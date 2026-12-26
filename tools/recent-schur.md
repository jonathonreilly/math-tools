---
name: A recent Schur coefficient controls interior zeros
does: Bound an entire disk zero count by any sufficiently recent nonnegligible reflection coefficient.
use_when: The final coefficient vanishes or is too small for a product-of-roots estimate.
kind: concentration
field: Orthogonal polynomials on the unit circle
status: proved
checked: CHECKED by Codex for both recursions, the Jensen equivalence and the all-zero tail
source: https://arxiv.org/pdf/2612.41390 · Theorem 1.2, Proposition 1.3 and §§3–5, especially Lemmas 4.1–4.2
found: 2026-12-26
---

## Statement

**PROVED.** Fix $|\alpha_j|<1$ and $\Phi_0=1$, $\Phi_{j+1}=z\Phi_j-\overline{\alpha_j}\Phi_j^*$, where $\Phi_j^*(z)=z^j\overline{\Phi_j(1/\bar z)}$. Let $N_n(r)$ count roots with multiplicities in $|z|\le r<1$. For $0\le j<n$, $\alpha_j\ne0$,
$$N_n(r)\le\frac{(n-1-j)\log4+\log(1/|\alpha_j|)}{\log((2+r)/(1+2r))}.$$
For every fixed $0\le r<1$, $N_n(r)=o(n)$ simultaneously iff one can choose $j_n<n$ with $n-j_n=o(n)$ and $-\log|\alpha_{j_n}|=o(n)$ for all sufficiently large $n$.

## Why it works

**CHECKED.** Set $b_n=\Phi_n/\Phi_n^*$ and $M_n=\max_{|z|\le1/2}|b_n|$. The forward disk automorphism sends $zb_n$ to $b_{n+1}$ with parameter $\bar\alpha_n$. The inverse sends $b_{n+1}$ back with negative parameter. Using the modulus bound $(s+t)/(1+st)\le s+t$ in both directions and $|\alpha_n|=|b_{n+1}(0)|$ gives
$$M_n/4\le M_{n+1}\le M_n/2+|\alpha_n|.$$
Each root inside $r$ contributes a Blaschke factor of modulus at most $(1+2r)/(2+r)$ on the half disk, proving the count. Conversely Jensen on the half circle gives $-\log M_n\le N_n(r)\log2+n\log(1/r)$ for $0<r<1$. Take $n\to\infty$ after division by $n$, then $r\uparrow1$. Iterating the upper recursion shows one of $2^{-n}$ or $2^{-(n-1-j)}|\alpha_j|$ is at least $M_n/(n+1)$, forcing the required recent index.

## Limits

The denominator tends to zero near the boundary. With a final run of $l$ zero coefficients $\Phi_n=z^l\Phi_{n-l}$, so the age loss is real. Radial concentration does not determine angular distribution. I did not check the literature comparisons.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A sublinear count can still hide one arbitrarily slow mode. Even $\alpha_{n-1}=0$ with a good preceding coefficient permits a root at zero.
- **PROVED · Simon’s ergodic zero concentration question (2026-12-26).** §5 uses positive frequency of coefficients bounded away from zero to obtain the recent indices, with no logarithmic moment assumption.
