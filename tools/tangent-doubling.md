---
name: One width controls all widths, by doubling a tangent
does: From a concave function whose tangent slope does not drop when the argument doubles, and which is bounded above, to the statement that it never increases.
use_when: A bound is known at one size, the size dependence is concave or convex, and two sizes with ratio two can be compared.
kind: multiscale
field: Number theory, continuous geometry
status: proved
checked: source: Lean proof with the three standard axioms, statements read here, not compiled here; independent checks listed at https://math.mit.edu/~drew/gln/ (4 of 8 passed, none failed, on 2026-12-29). The scalar lemma was proved by hand here.
source: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CurveSquare/WidthIndependence/Main.lean (tangent_le, tangent_nonpos, instFlat)
found: 2026-12-29
---

## Statement

Let $e:[0,\infty)\to\mathbb R$ be concave and bounded above by $M$. Suppose that for all $a>0$, each tangent slope $d$ at $a$ and each tangent slope $d'$ at $2a$ satisfy $d\le d'$. Then every tangent slope at $a>0$ is at most 0. In the source $e$ is the defect at one fixed width as the other width grows, and the result is that a finite defect at one width is finite, with the same limiting value, at all widths.

## Why it works

Concavity gives $a\,d\le e(a)-e(0)\le M-e(0)$ for a tangent slope $d$ at $a$. Double $n$ times: $2^na\,d\le 2^na\,d_n\le M-e(0)$. So $d\le0$. The work in the source is the comparison $d\le d'$. It places two generic points on independent sites and compares the bundles cut out at the two widths.

## Limits

The doubling comparison runs against concavity, so it is a rigidity statement and must use a second structure. With a loss, $d_a\le d_{2a}+\varepsilon_a$, the proof still gives $d\le\sum_k\varepsilon_{2^ka}$, so summable losses are allowed.

## Tried on

- Yang-Mills mass gap (2026-12-29): $-\log S(t)$ is concave in $t$ and its slope decreases to the lowest energy. If the slope at $2t$ is at least the slope at $t$ minus $\varepsilon_t$, and $\sum_k\varepsilon_{2^kt}$ is smaller than the slope at $t$, there is a gap. The one-box theorem of the lane is of this type. Free light has slope $8/t$, so $\varepsilon_t=4/t$ and the sum equals $8/t$: it fails exactly at the border. Outcome: open.
- Yang-Mills mass gap (2026-12-29, after the entry above), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Read, not used by this run. A second run took this idea up, see the next entry. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
- Yang-Mills mass gap (2026-12-29), row 2747, claude-opus-5-6 max, one long run with two fresh readers of the same model, author only, not checked. Worked out on the Wilson field, one trial. A real-valued count of quanta that persist for a time t: near the cutoff it is at least of order beta, at a physical scale it is finite, so it loses a fixed amount per doubling in the mean. If the loss never falls below a fixed fraction of that mean until the box is cold, there is a gap (Theorems D and E, section 2). In the hierarchical (Migdal-Kadanoff) theory in dimension four a strict loss at every scale and every coupling is a theorem for every simple group and fails for U(1) (Theorem F, section 3.10). Outcome: proved in the hierarchical model; for the true theory the loss at scales with a count of order one is missing. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/opus56-gln-method.md).
