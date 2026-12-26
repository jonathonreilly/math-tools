---
name: Two integral generators by preserving bad residues
does: Turn modular generators into a short integral generating list using one determinant and a second residue choice.
use_when: A rational generator exists and the modular generator count is small at finitely many exceptional primes.
kind: algebraic
field: Integral group rings and Morse theory
status: proved
checked: CHECKED by Codex for the simple-module test, denominator control and order of row operations. Geometric cancellations not audited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-nondegenerate-counterexample-to-the-Morse-number-Arnold-bound-September-23-2026/paper.pdf §2, augmentation and row lemmas, §§3–4, 6
found: 2026-12-22
---

## Statement

**PROVED** Let $G=A_5^k$ for finite $k\ge1$, $\Lambda=\mathbb Z[G]$ and $I=\ker(\sum n_g g\mapsto\sum n_g)$. As a right ideal $I$ needs at most two generators, although $k>60^m$ forces $d(G)>m$ for $m\ge0$ integral. Also for any finite $G$ a right unimodular row in $\mathbb Z[G]$ of length at least three can acquire a literal $1$ by additions $x_j\gets x_j+x_iq$ with $i\ne j$.

## Why it works

**CHECKED** The group bound follows by repeated coordinate tuples. Modulo $p$ test $I_p=I/pI$ against every simple right $\mathbb F_p[G]$-module $V$. Any homomorphism gives a cocycle $c(g)=\ell(g-1)$ with $c(gh)=c(g)h+c(h)$. Perfectness kills trivial targets. Otherwise a nontrivially acting factor has zero invariant space by normality and simplicity. Values at a 5-cycle and the 3-cycle on its first three letters determine restriction to this factor. A cocycle vanishing there takes invariant values on all commuting factors, hence vanishes. Thus $\dim\mathrm{Hom}(I_p,V)\le2\dim V$. Dividing by the endomorphism dimension bounds each simple multiplicity in the top by twice its regular multiplicity. Lift the resulting two generators through the nilpotent radical.

Set $n=|G|$, $z=n1-\sum_g g$. Match the first modular generator at $2,3,5$ by $y_0\in I$. Replace it by $y_1=y_0+30tz$. On $I$, left multiplication by $z$ is $n$ times identity, so some integer $t$ gives nonzero determinant of absolute value $D$. Then $DI\subset y_1 I$. Only at primes dividing $D$ choose the second residue, using the prepared partner at bad primes and $1-n^{-1}\sum_g g$ elsewhere. Chinese remaindering gives $y_2$. The remaining quotient is killed by $D$ and equals its own $p$-multiple for every $p\mid D$. It is zero.

For the row version correct $x_1$ over $\mathbb Q[G]$ to a unit by adding from the other entries' right ideal $U$. In the semisimple regular module $\ker(\pi L_{x_1})\simeq U$ for $\pi$ projection modulo $U$, by cancellation of the common quotient. Correct $L_{x_1}$ on that kernel to an isomorphism onto $U$, extending the correction by zero on a complement. The determinant polynomial is therefore nonzero, so integral additions give finite index $D$. Correct $x_2$ to a unit modulo each $p\mid D$ by the same argument modulo the radical and lift. Then $x_1a+x_2c=1$ for some $a,c$. Add right multiples $a(1-x_3),c(1-x_3)$ of the first two entries to the third.

## Limits

**CITED** The generator separation and stable range have classical antecedents (Cossey–Gruenberg–Kovács and Bass). Here the exact side and the literal identity enable geometric cancellation. Introduce two cancelling handle pairs to install the new columns, clear old columns and use exactness one degree up to get unimodular rows. Group-labelled intersections then pair with equal labels except for one identity point. Realizing the moves requires the level fundamental group and high-dimensional Whitney hypotheses. An arbitrary unit alone does not give this pairing.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. A bounded right-module generator count has no coefficient-norm bound. The scalar shift already costs $|G|$ in the model.
- **PROVED · Ordinary Morse-number Arnold bound (2026-12-22).** The paper uses two generators after stabilization and the growing group count before stabilization. Its [cap construction](cap-rotation.md) pays a fixed factor 16.
