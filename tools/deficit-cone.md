---
name: Bounding divisibility by the deficit in a filtered cone
does: Derive uniform high-filtration surjection and injection regions from a single cheap polynomial generator.
use_when: A graded approximation has exterior exceptions but only one repeatable generator below a target slope.
kind: bound
field: Homological algebra and stable homotopy
status: proved
checked: Codex checked the cone shift, digit weights, strict boundary and four high-filtration substitutions by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §§7.4–7.5, high-weight product bound and vanishing after the ninth differential
found: 2026-12-22
---

## Statement

**PROVED** mechanism in the paper's case. Let \(C^{f,d}\) be a cochain complex (degree \(f\), preserved weight \(d\)) with a filtration finite at each weight. Suppose on cohomology of its associated graded the leading cup map of an even cycle \(b^k\), \(k\ge1\), acts by multiplication by a free polynomial generator to power \(k\), after shifting the source filtration. Assume a monomial basis and additive deficit \(af-d\), with \(b\) of positive deficit \(\Delta\). Suppose all monomials without \(b\) have deficit at most \(B\).

Then multiplication by \(b^k\) on \(H(C)\) **into** \((f,d)\) is onto if \(af-d>B+(k-1)\Delta\) and injective if \(a(f-1)-d>B+(k-1)\Delta\). Source bidegree is \((f,d)-k|b|\).

**PROVED** instance. In the mod-three Moore Adams–Novikov \(E_2\)-term, \(d=t/4,\ |b|=(2,3)\), with \(b\) the Bockstein of \(t_1^3-v_1^2t_1\) up to sign. Take \(a=9/2,\ \Delta=6,\ B=11/2\). The two thresholds are \(d<9f/2+1/2-6k\) and \(d<9f/2-4-6k\).

## Why it works

**CHECKED.** Filter the mapping cone of the multiplication map. The first cohomology page is the quotient by \(b^k\), since the leading map has zero kernel. A surviving monomial contains at most \(k-1\) copies. Finite filtration makes the same slot of cone cohomology vanish. In the long exact sequence the cokernel embeds into that group, while the kernel comes from cone degree \(f-1\). This explains the different thresholds without claiming that divisibility lifts separately on each page.

**PROVED** source of the deficit. Filter the cobar complex by coefficient count, then decreasing coefficient weight and decreasing exponent tuple with highest index first. The initial coproduct is additive. Base-three digits give exterior generators \((1,w)\) and polynomial generators \((2,3w)\), \(w=3^j(3^i-1)/2,\ i\ge1,\ j\ge0\). **CHECKED** only weights \(1,3,4\) give positive exterior deficits, totaling \(7/2+3/2+1/2=11/2\). Only the weight-one polynomial contributes positively. Equality can be attained on the initial quotient by using all three exterior exceptions and \(b^{k-1}\). Strictness matters.

**CHECKED** passage through a further differential of shift \(J\) commuting with \(q=b^k\). Surjectivity into \(m\) plus injectivity into \(m+J\) lifts cycles. Injectivity into \(m\) plus surjectivity into \(m-J\) lifts boundary witnesses. At \(m=(f,(322+f)/4),\ k=6,\ J=(5,1)\), and next shift \(R=(9,2)\), the four conditions for surjectivity at \(m\) and injectivity at \(m+R\) on this homology reduce to \(17f>464,396,328,396\), respectively. Thus for \(f\ge30\), if the next differential satisfies \(d'P=\epsilon b^6\) with \(\epsilon\) a unit and \(d'b=0\), a cycle \(c=b^6 x\) forces \(d'x=0\), so \(c=d'(\epsilon^{-1}Px)\).

## Limits

A second repeatable generator of positive deficit can invalidate every uniform cutoff obtained this way. Infinite nonseparated filtrations can hide a residual class. I did not rederive the integral structure constants or the low-weight elimination.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** Excitations on disjoint plaquettes can repeat at the same cost. A bound on a single low-weight exception would have to survive arbitrarily many translates, with multiplicities included.
- **ARGUED — periodic families in stable stems (2026-12-22), worked in §7.** Seek a slope with exactly one repeatable favorable class. A competing polynomial generator at smaller weight per filtration is the fastest obstruction.
