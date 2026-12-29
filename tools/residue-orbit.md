---
name: Separating unlabelled measurements on a residue disc
does: Certify uniqueness up to a finite group using observed invariants and recursion on smaller stabilizers.
use_when: Repeated residues erase labels and a first derivative rank test loses symmetry directions.
kind: rigidity
field: Nonarchimedean geometry and invariant theory
status: proved
checked: Codex checked the frozen linear combination, invariant generation argument and scaling calculation. The global census, chart computations and exceptional rows were not replayed.
source: https://doi.org/10.5281/zenodo.25643684 §§4.1–5.2, pp. 7–9, Appendix C.2, pp. 25–26 and Lemmas G.2–3, R.8, R.11
found: 2026-12-28
---

## Statement

**PROVED.** Let a finite group $G$ of order prime to $p$ act linearly over $\mathbb Z_p$ on $m$ coordinates. Let $f_i$ be integral $G$-invariant power series evaluated on $(p\mathbb Z_p)^m$. Subtract their constant terms. If their reductions span $\mathfrak n/\mathfrak n^2$ in $\mathbb F_p[[x]]^G$, where $\mathfrak n$ is the zero-constant ideal, equality of the measurements implies the points are in one orbit. This applies to an equivariant parametrization containing every solution even if some parameter values do not solve the original equations.

**PROVED · Use with unlabelled lists.** Within a common residue class of solutions, group linear measurements separately by list and value modulo $p$. Each class sum or centered power sum is known without ordering. For two *different* residue solutions $z,z'$ with the same multisets, choose coefficients depending only on list and residue. If the weighted sum kills both linearized constraint kernels modulo $p$, its value modulo $p^2$ is fixed on each set of lifts. Unequal values at one lift each exclude the collision. This last test assumes integral polynomial constraints and at least one lift per residue.

## Why it works

**CHECKED.** Lifts differ by $pY$ with $Y$ in the linearized kernel, giving the frozen-sum test. On a common disc use Reynolds averages to compute homogeneous invariants modulo products of positive-degree invariants. Check **joint** rank across degrees, including fixed linear coordinates. If the ideal of already found positive-degree invariants in the ambient polynomial ring contains every monomial of a degree, all higher invariant terms decompose by averaging the coefficients. Spanning the cotangent space generates the completed invariant ring by successive approximation modulo powers of $\mathfrak n$. Averaging commutes with reduction, so repeat on each residual multiple of $p$ to lift generation. Equal evaluations then agree on invariant polynomials. These separate two disjoint finite orbits by interpolation over $\mathbb Q_p$ and averaging, followed by clearing denominators.

**PROVED / CHECKED · If rank fails.** After fixing measured coordinates, use a stable slice with no fixed transverse vectors. For each measured series with all terms below degree $d$ exactly zero after constant subtraction, scale $x=p^e u$ at the smaller valuation and divide by $p^{ed}$. Its first form survives modulo $p$. If such forms separate all leading directions including zero up to $G$, align the directions and take a lift $v$ fixed by $H=\operatorname{Stab}_G(\bar u)$ by averaging. Substitute $u=v+z$ and subtract the value at $v$. The reduced functions are translates of the first forms. Apply the criterion again for $H$ or verify these hypotheses recursively on every resulting slice. Nonzero direction and absence of fixed vectors ensure $|H|<|G|$.

## Limits

**CHECKED.** A missing lower jet only modulo $p$ is unsafe. For $px+x^2$ division by $p^{2e}$ leaves $p^{1-e}u$. Projectivizing a direction for enumeration never grants an extra scaling symmetry. In the paper the lists are $P_{ii}$ and $P_{ii}+P_{jj}+2P_{ij}$ on a rank-two projector in the sum-zero space of six coordinates, with $p=17$. Its real analogue fails according to the source.

## Tried on

- **ARGUED · Unlabelled reconstruction (2026-12-28), used in the source.** Try a common tangent annihilator before enumerating all matchings at the next digit.
- **ARGUED · Yang–Mills (2026-12-28), no direct use.** The finite stabilizer and nonarchimedean small disc do not model a full real gauge orbit or give a uniform norm bound.
