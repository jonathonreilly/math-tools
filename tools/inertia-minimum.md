---
name: Detecting unramified descent by a unique minimizing valuation
does: Prove that a splitting field is unramified by comparing two multiplicity-one minima and a faithful residue action.
use_when: The generic fiber becomes constant after a finite extension but the cover might branch at moving divisors.
kind: algebraic
field: Birational geometry
status: proved
checked: Codex checked the affine valuation transformation, inertia inclusion and the multiplicity dependence.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Kodaira-dimension-and-whole-fiber-variation-September-26-2026/paper.pdf) §7, unramifiedness at moving divisors [TeX lines 298–465](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Kodaira-dimension-and-whole-fiber-variation-September-26-2026/build/sections/07-descent.tex#L298-L465)
found: 2026-12-22
---

## Statement

PROVED (local criterion extracted from §7). Work with characteristic-zero function fields and divisorial valuations trivial on the ground field, with residue characteristic zero. Let $L/K$ be regular, $K'/K$ finite Galois, $L'=LK'$. Fix a prime $P$ of $K$ and $P'$ of $K'$ over it. For each prime $Q$ of $L$ over $P$ write $m_Q=v_Q(t_P)$ for a uniformizer $t_P$, and let $r_Q$ be the order of a fixed rational relative pluricanonical form divided by its degree, measured on smooth models using total canonical minus pulled-back base canonical orders. Use the pulled-back relative form upstairs and the same definitions over $P'$. Assume

1. $(1+r_Q)/m_Q$ is minimized at some $Q$ with $m_Q=1$.
2. Upstairs over $P'$ the minimizer $S'$ is unique and $m_{S'}=1$.
3. The base inertia group at $P'$, acting via $\mathrm{Gal}(L'/L)=\mathrm{Gal}(K'/K)$, preserves $S'$ and acts faithfully on its residue field.

Then $P'/P$ is unramified.

## Why it works

CHECKED. For a prolongation $Q'$ over $P'$, let $e$ and $f$ be base and total ramification indices. Valuing $t_P$ and differentiating uniformizers gives
$$
 m_{Q'}=fm_Q/e,\qquad r_{Q'}=fr_Q+f-1-(e-1)m_{Q'}.
$$
Thus the ratio changes by $x\mapsto ex-(e-1)$. Every prolongation of the chosen minimizer over $P'$ minimizes there. One exists by Galois transport and every competing prime restricts to a divisorial one. Hence $Q'=S'$ and $f=e$. Total inertia injects into base inertia by residue inclusion, and their orders equal the indices by tame valuation theory (CITED). The groups coincide, so faithfulness forces both trivial.

PROVED way to get hypothesis 2. On a smooth proper constant model with smooth geometrically integral special fiber, a scalar times a regular pluriform contributes a common scalar shift plus $(A(v)+v(D)/p)/v(S')$ with $A$ log discrepancy and $D$ the horizontal effective zero divisor of the degree-$p$ form. The special prime gives one after the shift. Any smaller center has an extra vanishing parameter, so $A(v)>v(S')$.

## Limits

Without the first multiplicity one only $e=fm_Q$ follows when the upstairs multiplicity is one. Faithfulness is essential, as adjoining an unrelated ramified root of a base parameter to a constant family illustrates. I did not check the global construction of the splitting cocycle or marked models.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Gauge stabilizers give no divisorial ramification indices in the proposed probability problem.
- Isotriviality over special bases — ARGUED, untested beyond this source. Check the multiplicity of an actual minimizing prime before invoking purity.
