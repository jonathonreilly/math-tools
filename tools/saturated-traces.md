---
name: Reconstructing a module from traces on full weight spaces
does: Reverse a chain of possibly noncommuting singular twists using one commuting localization and interpolation on a grid.
use_when: A submodule can lose multiplicities at singular weights, but a large power of each denominator clears any finite list of vectors.
kind: algebraic
field: Representation theory
status: proved
checked: Reader checked the twist sign, interpolation, and recovery from one weight. Existence of a suitable basis in the affine application was not independently checked.
source: https://arxiv.org/pdf/2612.40827 §5.1 (5.1)–(5.2), §5.4 and §6 Theorem 6.3, PDF pp. 15, 17, 21–22. This is the reconstruction step with its inputs exposed.
found: 2026-12-26
---

## Statement

PROVED. Use a complex Lie algebra with an abelian weight subalgebra $\mathfrak h$, and an enveloping algebra $U$ that is a direct sum of adjoint weight spaces. Write $U_0$ for weight zero. All modules below are direct sums of finite-dimensional $\mathfrak h$-weight spaces. For a denominator $f$ of weight $-\alpha$ assume its powers admit Ore localization $D_f$, with locally nilpotent $\operatorname{ad}f$. On a module where $f$ is bijective, the twist $\Phi_f^x$ acts by substituting
$$\Theta_f^x(u)=\sum_{j\ge0}\binom{x}{j}(\operatorname{ad} f)^j(u)f^{-j}.$$
A vector of weight $\nu$ acquires weight $\nu+x\alpha$.

Suppose $M=M_0$ is simple. For $1\le j\le s$ take a denominator $f_j$ of weight $-\alpha_j$, bijective on $M_{j-1}$, and
$$M_j\subseteq\Phi_{f_j}^{-x_j} M_{j-1},\qquad D_{f_j}M_j=\Phi_{f_j}^{-x_j} M_{j-1}$$
via the inclusion. Let $Q$ be a lattice containing the $\alpha_j$ with complex-linearly independent basis $\Gamma$. Suppose there are pairwise commuting denominators $f_\gamma$ of weights $-\gamma$ for $\gamma\in\Gamma$, bijective on $M$, injective on $N=M_s$, with the same localization and nilpotence properties. Put $\xi=\sum_j x_j\alpha_j=\sum_\gamma y_\gamma\gamma$. Then
$$M\simeq \Big(\prod_{\gamma\in\Gamma}\Phi_{f_\gamma}^{y_\gamma}\Big)D_\Gamma N,$$
where $D_\Gamma$ inverts those commuting denominators. The original $f_j$ need not commute with each other.

## Why it works

CHECKED. The finite sum at integer $n\ge0$ is conjugation by $f^n$. Polynomial continuation gives the group law of twists. In particular $[f,H]=\alpha(H) f$ gives the plus sign in the weight shift. Commuting denominators are fixed by each other's twists.

PROVED. Fix any $\mu$ and $u\in U_0$. On $\mu+Q$, $M$ has constant multiplicity $d=\dim M_\mu$, and the trace of $u$ extends to a polynomial $p$ on $\mu+\mathbb C Q$ by tracing $\prod_\gamma\Theta_{f_\gamma}^{z_\gamma}(u)$ on $M_\mu$ at coordinates $\mu+\sum z_\gamma\gamma$. Negative integers follow by the group law.

At stage $j$ translate that coset by $-\sum_{i\le j}x_i\alpha_i$. The multiplicities are at most $d$ by inclusion. Equality occurs somewhere because one common power of $f_j$ moves a basis of a full twisted space into $M_j$. At any equality point $\nu-x_j\alpha_j$ the entire twisted space occurs. By bijectivity the previous stage has full dimension on $\nu+\mathbb Z\alpha_j$. Induction identifies the trace of $\Theta_{f_j}^{t}(u)$ at $\nu$ with $p(\nu+t\alpha_j)$ at all integers. Evaluating at $-x_j$ gives the trace at the current point.

At the last stage injectivity propagates one full space through a whole grid $\nu-\sum_\gamma\mathbb N\gamma$. Localization cannot exceed $d$ since a common denominator takes any finite independent set back into $N$. The localized trace polynomial coincides with $p$ on the grid, hence everywhere by interpolation one coordinate at a time. Twisting by $\xi$ gives a module $W$ with the original dimensions and traces, including zero spaces.

CHECKED. At one nonzero weight, $M_\mu$ is simple over $U_0$ since every nonzero vector generates $M$. In the finite-dimensional image on $M_\mu\oplus W_\mu$, a lift of each simple block identity modulo the radical measures its composition multiplicity by trace divided by simple dimension. Hence $W_\mu\simeq M_\mu$. The induced module $U\otimes_{U_0}M_\mu$ has generating weight space exactly $M_\mu$ by the weight grading. Every proper submodule misses it, as does their sum. Its unique simple quotient is $M$. Therefore $UW_\mu$ surjects onto $M$ and equality of all weight dimensions forces $UW_\mu=W\simeq M$.

## Limits

Full traces of all zero-weight operators are essential. Equal dimensions alone cannot resolve central characters. Without simplicity, traces can miss extensions. Without a grid in every independent coordinate, a nonzero polynomial can vanish on all the observations. The affine paper also constructs the commuting basis under its specific root hypotheses.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Trace interpolation would first require a finite polynomial dependence and an invertible shift between full weight spaces. A transfer eigenvalue raised to a varying time generally has neither property.
