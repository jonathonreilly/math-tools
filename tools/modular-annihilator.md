---
name: Large idempotents with opposite augmentation annihilators
does: Builds a positive fraction of regular rank killed on opposite sides by powers from two conjugate subgroups.
use_when: A local idempotent must vanish in an ordered product while keeping large rank.
kind: construction
field: Modular representation theory
status: proved
checked: Codex · Checked the degree count, determinant monomials, rank normalization and ordered divisibility.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kaplanskys-Direct-Finiteness-Conjecture-in-Odd-Characteristic-September-26-2026/paper.pdf §§2–3, annihilated columns and weighted pairings
found: 2026-12-27
---

## Statement

PROVED · With the paper's parameters $m=\binom{1200}{600}$ and $p$ the least divisor greater than one of $(m!)^2+1$, let $K=\mathbb F_{p^4}$, $M=p^4-1$, $P=\mathbb F_p^3$, $A=(\mathbb Z/M)^P$ and $H=A\rtimes P$ by translation. Let $u(s)$ denote translation by $s$, $c\in A$ the indicator of zero, $v(s)=cu(s)c^{-1}$ and $\ell=(p-1)/2$. There is an idempotent $e$ of $K[H]$ with $\dim_K eK[H]>|H|/96$ and
\[
 (u(s)-1)^\ell e=e(v(s)-1)^\ell=0\quad(s\in P).
\]
The local proof only uses $p>600$ prime and this field size.

## Why it works

Write $L_s$ for translation matrices on $K^P$. Apply monomials in the three commuting $X_j=L_{e_j}-1$ with exponents below $p$ to the origin vector. They form a basis by expanding translations. Keep columns $B$ of degree at least $3(p-1)-\ell+1$. The count is $h=\binom{\ell+2}3>p^3/48$ by reflecting exponents. Since $X_j^p=0$, $(L_s-I)^\ell B=0$ and transposing at $-s$ gives the row version.

For each character $\lambda$ of $A$ with free translation orbit put $D=\operatorname{diag}((x\lambda)(c))_{x\in P}$. Keep one representative per orbit admitting invertible $N=B^\top D^{-1}B$. In its matrix block put $BN^{-1}B^\top D^{-1}$ and put zero elsewhere. Matrix units are $p_{x\lambda}u(x-y)$ with $p_\chi$ the normalized character projection. This projection fixes $B$, and the row factor cancels $D$ on the conjugate action $DL_sD^{-1}$.

CHECKED · Over all characters the diagonal entries are independent uniform nonzero scalars. Cauchy–Binet gives distinct square-free monomials with coefficients squares of maximal minors, at least one nonzero. Singular fraction is at most $h/M$ by the polynomial grid bound. Nonfree fraction is at most $(p^3-1)M^{-p^2(p-1)}$ by counting translation cycles. Together they cost less than half. Each selected orbit contributes $hp^3$ regular rank, giving the stated fraction.

## Limits

Only the abelian normal subgroup has been Fourier decomposed. If an outgoing generator and the next incoming generator are identified as $y$ of order $p$, the first idempotent is right divisible by $(y-1)^{p-\ell}$ by a coset basis over $K[X]/X^p$. Since $p-\ell>\ell$, the ordered product vanishes. The reverse need not. Embedding all local groups after identification is separate (§4). I did not audit all the diagram reductions there.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. A unitary translation minus identity is normal. Taking a power does not increase its kernel, destroying the large modular annihilator.
