---
name: Dividing an anti-invariant character after CM enlargement
does: Factor a finite additive character through conjugation and a Frobenius difference while killing its local restrictions above a chosen prime.
use_when: An integral character obstruction survives rational averaging and enlargement may depend on the character.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the doubled level, prime-by-prime division and normal subgroup descent
source: https://hexagonmath.org/2612.05894v1 §5.2–5.3, character separation and division, and §8.2 for the conditional application
found: 2026-12-22
---

## Statement

PROVED in the character argument. Let $K$ be the compositum of CM fields in $\overline{\mathbb Q}$, $H_K=\mathrm{Gal}(\overline{\mathbb Q}/K)$, $M=\mathrm{Hom}_{\mathrm{cont}}(H_K,\mathbb Q/\mathbb Z)$ with action $(g\chi)(h)=\chi(g^{-1}hg)$. Fix complex conjugation $c$ and a lift $\varphi$ of arithmetic Frobenius at $p$ with $p$-adic cyclotomic value of infinite order. Then
\[
 (1-\varphi)(1-c)M=\{\chi:c\chi=-\chi\}.
\]
For a finite Galois CM field $F_0$ and a continuous finite-order anti-invariant character of its absolute Galois group, after restriction to some finite Galois CM enlargement $F$ one can take a finite-order preimage $\xi$ on the absolute Galois group of $F$ vanishing on the local groups at every $w\mid p$.

## Why it works

CITED inputs include Kummer theory, Hilbert 90 and Krasner's lemma. CHECKED. In compatible Kummer coordinates $c[x]_m=-[\bar x]_m$. Anti-invariance gives $x/\bar x=u^m$. The positive root of unity $u\bar u$ is one. Write $u=v/\bar v$, so $y=x/v^m$ is real. Then $[x]_m=[y^2]_{2m}=(1-c)[y]_{2m}$, including at two.

For each $\ell$ the tower $[x]_{\ell^i}$ is the image of a divisible group. Choose $r$ fixing $x$ under $\varphi^r$. On that image $1-\varphi^r$ is multiplication by a nonzero $\ell$-adic integer, hence onto. Factor it through $1-\varphi$. The two actions commute since conjugation is central on $K$ and inner actions on characters are trivial. To descend, choose open normal $U$ in the absolute Galois group of $\mathbb Q$ with $U\cap H_K$ in the kernel. Extend over $H_KU$ trivially on $U$, then enlarge inside $K$ to kill the residual difference. Adjoin a totally real Galois splitting field whose completion contains that of the fixed field of $U$ at $p$, by simultaneous real and local polynomial approximation. Normality treats every place.

## Limits

No uniform enlargement is given. The paper's Shimura results assume algebraicity of rational Hodge classes on CM abelian varieties. The character argument alone does not discharge that input. I did not audit the reciprocity comparison.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No evident use for the Wilson measure. The divisible character tower and local-removal hypothesis have no identified counterpart.
