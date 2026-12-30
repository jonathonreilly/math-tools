---
name: Canonical filtrations and slopes with real-valued sizes
does: From a modular real-valued rank and a supermodular degree on a lattice, to a unique largest optimizer at each slope, with slopes that add over independent copies.
use_when: One wants a canonical worst part of a system that respects all symmetries, or an argument by integrality or dimension count in a setting that has no whole numbers.
kind: rigidity
field: Number theory, continuous geometry
status: proved
checked: source: Lean proof with the three standard axioms, statements read here, not compiled here; independent checks listed at https://math.mit.edu/~drew/gln/ (4 of 8 passed, none failed, on 2026-12-29). The uniqueness step was checked by hand here.
source: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Slopes/HarderNarasimhanSteps.lean, https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Slopes/TensorSlopes.lean, https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs.lean (Ranked, World)
found: 2026-12-29
---

## Statement

Let $r$ be a strictly increasing real-valued function on a lattice with $r(x\vee y)+r(x\wedge y)=r(x)+r(y)$, and let $d(x\vee y)+d(x\wedge y)\ge d(x)+d(y)$. For each real $t$ the maximizers of $d-t\,r$ are closed under $\vee$ and $\wedge$. If a largest one exists, it is unique, it decreases as $t$ grows, and every symmetry fixes it. In the source, ranks take all real values as in von Neumann's continuous geometry, a rank of a product of independent copies is the product of ranks, and upper bounds on slopes add: slopes at most $a$ and at most $b$ give at most $a+b$ for the product.

## Why it works

If $x,y$ are maximizers, add the two inequalities: $x\vee y$ and $x\wedge y$ together reach at least twice the maximum, so both reach it. Real ranks replace the whole-number dimensions of the classical theory. Exactness then comes from products of many copies, not from integrality.

## Limits

Existence of the largest optimizer needs compactness or completeness. The additivity of slopes over copies is the deep part, and it needs the packing of $n$ copies of the line into one.

## Tried on

- Yang-Mills mass gap (2026-12-29): the trial of the November proof of the Riemann hypothesis stopped because the problem has no whole number to win a sign from (lane, gap-rh-tools-transfer-fable.md). Here no whole number is used, so that reason does not apply. The first question is which object of the lattice theory has a modular size and a supermodular degree; an entropy of regions is submodular and is one candidate. Outcome: open, FINISH row 2746.
- Yang-Mills mass gap (2026-12-29, after the entry above), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Not used by this run. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
- Yang-Mills mass gap (2026-12-29), row 2747, claude-opus-5-6 max, one long run with two fresh readers of the same model, author only, not checked. Worked out on the Wilson field, one trial. The stop without a whole number: fewer than alpha log 2 quanta in a box are none (Lemma Q, section 2.7). The literal reading with the entropy of regions as a supermodular degree is the known entropic c-theorem (section 5.3). Outcome: the stop works; the entropy reading bounds from the wrong side. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/opus56-gln-method.md).
