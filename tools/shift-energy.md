---
name: An energy with a known shift law fixes every growth rate
does: From a nonnegative energy on test functions that scales by a known factor under shifts, to the exact growth rate of every character it controls.
use_when: A quantity is sampled along a one-parameter flow (time, or the logarithm of a scale), and a crude bound by some quadratic functional is available but a rate is wanted.
kind: decay-and-gaps
field: Number theory, continuous geometry
status: proved
checked: source: Lean proof with the three standard axioms, statements read here, not compiled here; independent checks listed at https://math.mit.edu/~drew/gln/ (4 of 8 passed, none failed, on 2026-12-29). The elementary version below was derived by hand here (Claude Opus 5.6).
source: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Zeros/Energy.lean (structure Energy), https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/WeilInequality.lean
found: 2026-12-29
---

## Statement

**In the source.** On a group $Z$ with a height $\mathrm{pos}:Z\to\mathbb R$, an energy $E\ge0$ on compactly supported bumps with: $E(tA)=t^2E(A)$; $\sqrt{E(A+B)}\le\sqrt{E(A)}+\sqrt{E(B)}$; $E(A\text{ shifted by }z)=e^{\mathrm{pos}(z)}E(A)$; $E(A*B)\le E(A)E(B)$; a submodular law for $\max$ and $\min$; and semicontinuity. For each narrow positive bump $f$ it leads to
$$\sum_p \log p\, f(p\,z^{-1})\le e^{\mathrm{pos}(z)}\!\int e^{\mathrm{pos}(u)}f(u)\,du+C\,e^{\mathrm{pos}(z)/2},$$
a main term with a square-root error.

**Elementary version.** Let $\chi$ be a character of the flow with $|\hat A(\chi)|\le C\sqrt{E(A)}$ for all $A$ and $\hat A(\chi)\ne0$ for one $A$. Then the shift law alone gives $|\chi(z)|=e^{\mathrm{pos}(z)/2}$ for every $z$. If also $E(A*B)\le E(A)E(B)$, the constant $C$ may be replaced by 1.

## Why it works

Apply the bound to the $n$-fold shift: $|\chi(z)|^n|\hat A(\chi)|\le C e^{n\,\mathrm{pos}(z)/2}\sqrt{E(A)}$. Take $n$-th roots, then use $z^{-1}$ for the other side. For the constant, use $A^{*n}$ in the same way. The rate comes from the shift law, not from the size of $C$.

## Limits

The whole content is in building $E$. An exact shift law gives an exact power, so for a gap one needs the one-sided law $E(A\text{ shifted by }a)\le e^{-\delta a}E(A)$ for $a>0$. A scale-invariant theory has $\delta=0$.

## Tried on

- Yang-Mills mass gap (2026-12-29): use the flow $u=\log R$ and $Z(R)=R^8S(2R)$, with $S$ the reflected momentum pair. A bound $\int Z(e^u)A(u)\,du\le C\sqrt{E(A)}$ with the one-sided law gives a power decay of $Z$, and that is enough for a gap by the lane's threshold theorem. Quickest test that would kill it: any $E$ that is also valid for free light has $\delta=0$, so $E$ must use the non-Abelian structure. Outcome: open, FINISH row 2746.
- Yang-Mills mass gap (2026-12-29, after the entry above), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Read and compared, not used in a proof. In the source the saving is made on a remainder beside a main term. For the gap the whole normalized signal has to become small, and light keeps it. The step that is missing is a loss at each change of scale. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
- Yang-Mills mass gap (2026-12-29), row 2747, claude-opus-5-6 max, one long run with two fresh readers of the same model, author only, not checked. Worked out on the Wilson field, one trial. Boosts as the exact shift law: the two null directions give that the pressure is at most C T^2, and exponent 2 is exact for every argument that uses only shapes, tilts and boosts of the box (Theorem 6, section 5.1). Outcome: failed: weaker than light in four dimensions. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/opus56-gln-method.md).
