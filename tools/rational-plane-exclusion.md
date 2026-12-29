---
name: Excluding rational planes along a whole analytic family
does: Use a rank dichotomy and one transcendental parameter to rule out rational isotropic three-planes uniformly.
use_when: Pointwise generic avoidance leaves exceptional parameters and the perturbation must be flat at a boundary.
kind: counterexample
field: Complex geometry
status: proved
checked: Codex checked both rank branches, the arithmetic independence argument and the topological obstruction. Mirror identifications were not checked.
source: https://github.com/fireflySentinel-experiments/wp-open-math-problem-llm-experiment/blob/912d4edc8afd0cdaffa56dc2e66c747b7f5a3202/syz-conjecture/paper/syz_abelian.pdf Lemma 2.1 and Proposition 3.1, pp. 2–4
found: 2026-12-28
---

## Statement

**PROVED.** On $\mathbb R^6/\mathbb Z^6$ write $z_j=x_j+\tau y_j$, $\tau=u+iT$, $u\in\mathbb R$, $T>3$. Put $L(S)=\sum S_{ij}dx_i\wedge dy_j$, $R(A)=\sum_{i<j} A_{ij}\Re(dz_i\wedge d\bar z_j)$. Let $A$ be alternating with upper entries $\sqrt2,\sqrt3,\sqrt5$ in lexicographic order, and $D$ symmetric with upper entries including diagonal $\sqrt7,\sqrt{11},\sqrt{13},\sqrt{17},\sqrt{19},\sqrt{23}$ in that order. Then
$$
 W=L(I)+e^{-T^2}(L(D)+R(A))
$$
is Kähler and has no isotropic three-plane spanned by rational vectors. The relative perturbation is $o(|e^{2\pi i\tau}|^N)$ for every fixed $N>0$.

## Why it works

**CHECKED.** In the orthonormal coframe $(dx+u\,dy)/\sqrt T,\sqrt T\,dy$ the perturbation has operator norm at most $(15+6T)e^{-T^2}<1$. If a rational three-plane $U$ were isotropic, restrictions of the $L(S)$ for rational symmetric $S$ must span its alternating forms. Otherwise an annihilating bivector is decomposable in dimension three. On its rational two-plane all coordinate projections have rank at most one by diagonal tests. Write them as $c_i\ell_i$ with $c_i\in\mathbb Q^2$. Off-diagonal tests force $c_i,c_j$ parallel when the functionals are independent. Two independent functionals exist, so every nonzero projection has common direction $(s,t)$. On a basis $(sv,tv),(sw,tw)$ the surviving term is $e^{-T^2}|s+t\tau|^2v^tAw\ne0$.

Expand $R=R_0+uR_1+(u^2+T^2)R_2$. On $U$, the columns $L(I),R_1,R_2$ over $k=\mathbb Q(\sqrt2,\sqrt3,\sqrt5)$ must be independent. A left null functional would kill $R_0+L(D)$, hence every $L(S)$ by independence of $1$ and the six radicals over $k$ (distinct prime square classes). Solving makes $e^{T^2},u,u^2+T^2$ algebraic, contradicting **CITED** Hermite–Lindemann.

## Limits

**PROVED.** A nonzero closed calibrated integral three-current supported on a topologically embedded three-torus has nonzero class by its calibration. The inverse embedding extends to a neighbourhood by extending circle coordinates and radial projection. The retraction there, followed by inclusion, is homotopic in the ambient torus to inclusion after shrinking. Thus the class is proportional to the wedge of the three integral first-homology images. Testing $W\wedge\eta$ for every constant one-form $\eta$ forces isotropy. This uses a varying Kähler class and does not exclude a fibration for a fixed polarization.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct use. Beyond-all-orders sensitivity is a caution about perturbative data, with no bound on the Wilson measure.
- Strominger–Yau–Zaslow conjecture (2026-12-28) · **PROVED** obstruction to global special Lagrangian torus fibres in these metrics. The paper treats the mirror conditions separately.
