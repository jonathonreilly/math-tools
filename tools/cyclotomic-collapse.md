---
name: Removing a Sylow factor from a short Fourier zero
does: Turns a minimal character cancellation into an injective projection and a tiling complement.
use_when: A short sum of roots vanishes and one prime component can be erased modulo that prime.
kind: rigidity
field: Finite harmonic analysis
status: proved
checked: CHECKED by Codex by an algebraic norm argument replacing the coefficient step on pp. 6–7.
source: https://arxiv.org/pdf/2612.40943v1 §§2.2–3, Prop. 3 and Thm. 1, pp. 4–8
found: 2026-12-26
---

## Statement

**PROVED** (quotient), **CHECKED** (strengthened application). Let $G=P\times B$ be finite abelian, $P$ its Sylow $p$-subgroup, $p$ the smallest prime dividing $|G|$. If $|A|=p$ and just **one** character $\chi=\alpha\gamma$ on $P\times B$ sums to zero on $A$, then $\gamma$ is constant on the $B$-coordinates of $A$, and $\alpha$ maps the $P$-coordinates bijectively to a coset of the $p$th roots. In particular $A$ tiles by translation. For spectral $A$, divide two distinct orthogonal characters to get this hypothesis.

## Why it works

Put $m=\exp B$, $p^k=\exp P$. Send $\zeta_{p^k}$ to $1$ in $\mathbb Z[\zeta_m,\zeta_{p^k}]$. The resulting quotient is $\mathbb Z[\zeta_m]/p$ since the relative minimal polynomial is $\Phi_{p^k}$ by coprimality and $\Phi_{p^k}(1)=p$. Thus $S=\sum_A\gamma(b)=pg$ for an algebraic integer $g$. **CITED** (Lam–Leung, paper Prop. 1) a nonempty zero sum of $m$th roots needs at least the least prime factor of $m$. Hence $S\ne0$, also clear for $m=1$.

**CHECKED.** All conjugates of $g$ have modulus at most one by the triangle inequality. The absolute norm is a positive integer, forcing equality in every embedding. Equality in the original triangle inequality makes all $p$ terms identical. Now sum the remaining $p$-power roots. Their exponent-count polynomial of degree $<p^k$ is divisible by $\sum_{j=0}^{p-1}X^{jp^{k-1}}$. The quotient has degree $<p^{k-1}$, so the coefficients repeat in $p$ blocks. Total weight $p$ gives a single one per block. For $\pi(x,b)=\alpha(x)$, take representatives $R$ of $\operatorname{im}\pi/\mu_p$. Then $\pi^{-1}(R)$ is a complement by uniqueness in the image and injectivity on $A$.

## Limits

Divisibility in the cyclotomic ring alone does not give coefficientwise divisibility in a redundant power list. I could not justify the paper's cancellation prescription. The norm argument bypasses it. The paper's Lemma 1 also needs to exclude singletons. With more than $p$ terms the norm bound exceeds one. The cited minimum-length theorem was not rederived.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Exact abelian zeros do not bound a small positive Wilson trace. The proposed rigidity would already apply to cyclic groups.
- ARGUED · One-dimensional Fuglede problem (2026-12-26) — try the quotient on fibers of a cyclic spectral set. First check whether each fiber has length at most $p$ and a nonzero projected sum. Open beyond that constraint.
