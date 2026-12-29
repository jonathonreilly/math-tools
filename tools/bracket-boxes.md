---
name: Normalizing anisotropic boxes by a maximum-weight bracket basis
does: Keeps all rescaled brackets bounded and a generator product submersive even in degenerating nilpotent geometries.
use_when: Different generator directions become large at different positions and their brackets can have zero net weight.
kind: multiscale
field: Lie groups and large-scale geometry
status: proved
checked: Codex checked the basis exchange inequality, limiting generation and the zero-weight example by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quasi-isometric-recognition-of-virtually-polycyclic-groups-September-24-2026/paper.pdf §§3.1–3.2, box calculus and generator product schemes
found: 2026-12-28
---

## Statement

**PROVED** in the paper’s nilpotent model. Let $N$ be a connected simply connected real nilpotent Lie group of class $m$, with generators $X_i$ of its Lie algebra projecting to a basis modulo commutators. Use the finite list of all nonzero bracket words of lengths $1,\ldots,m$, retaining distinct expressions. Give letter $i$ size $e^{rs_i}$, $r\ge0$, and word $Z$ size $e^{rh_Z}$ where $h_Z$ sums its letter exponents with repetition. In §3, $s_i=\max_E\alpha_i$ for real weights on a compact template $E$. Choose a word basis maximizing $P=\sum_{Z\in\mathcal B}h_Z$ and use $e^{rh_Z}Z$ as coordinates.

The exponential image of the radius-$L$ log cube has Haar volume comparable to $L^{\dim N}e^{rP}$ for $L>0$. Structure constants and BCH polynomial coefficients in these coordinates are bounded uniformly in the scales. A product of $k$ cube elements lies in a cube of radius $C(1+k)^b(1+L)^b$ for fixed model constants. At fixed $L$ every cube element is a product of uniformly boundedly many $\exp(t e^{rs_i}X_i)$ with uniformly bounded $|t|$. Along any sequence a subsequence has one fixed product pattern with normalized endpoint polynomials converging to a map of full differential rank somewhere. **CHECKED** this part of the proof works for arbitrary real $s_i$.

## Why it works

**CHECKED.** In $Y=\sum c_Z Z$, every nonzero coefficient permits exchanging $Z$ for $Y$. Thus $h_Y\le h_Z$ there. The scaled coefficients are bounded and brackets have the sum exponent. BCH terminates and its degree-$j$ terms have at most order $(1+k)^j$ choices of factors. The exponential Jacobian is one in Haar log coordinates. In the Heisenberg example with weights $+1,-1$ on $[a,b]$, the commutator exponent is $b-a$, giving total exponent $2(b-a)$ even though its weight is zero.

**PROVED.** Freeze the maximizing basis and pass to a limit of structure constants. Each basis word in normalized letters still gives its exact coordinate vector. Thus the limiting generators still generate. The span of their conjugates by generator products contains all brackets by differentiation. Select a basis of conjugates $\operatorname{Ad}_{g_j}X_{i_j}$ in normalized coordinates. The product of $g_j\exp(t_jX_{i_j})g_j^{-1}$ is submersive at zero. The inverse function theorem persists on a common neighborhood. Divide bounded log coordinates into a fixed number of equal parts, then use compactness for a uniform word bound.

## Limits

No automatic volume claim for a chosen measurable section of parameters. Use [the restricted-image estimate](restricted-polynomial-volume.md) on a parameter set of known volume instead. Nilpotence and the fixed word list are essential to this proof. I did not check all ambient path-lifting or multiplicity estimates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed directly.** Commutators can restore a missing Lie direction, but $\mathfrak{su}(2)$ is perfect and iterated brackets recur. The basis modulo commutators is empty. A graded approximation would require a separate uniform bound on the discarded brackets.
- **ARGUED · Quasi-isometric classification of nilpotent groups (2026-12-28), untested.** First compare the exponents for two candidate filtrations. If both give the same bracket widths this count cannot distinguish them.
