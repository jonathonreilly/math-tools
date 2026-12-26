---
name: Two-scale agreement under common minorization
does: Turns agreement of outer and inner observations into a deterministic common limit using only one fixed share of common conditional law.
use_when: Boundary data vary, but comparable inner records coexist with a predictor that is accurate on average.
kind: rigidity
field: Probability and random interfaces
status: proved
checked: CHECKED by Codex by direct finite-size integration and the rare-state example in the coverage note. The uniform strand comparison is a separate paper input.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Uniform-real-Lipschitz-surfaces-on-the-triangular-lattice-October-6-2026/paper.pdf §10, common lower bound for two-scale readings and universal height gap, with §9 (G7), (G9)–(G12)
found: 2026-12-22
---

## Statement

**PROVED.** In each of finitely many experiments \(i\) let \(U_n^i,V_n^i\in[-M,M]\), \(U_n^i\) measurable with respect to \(\mathcal A_n^i\), \(E|U_n^i-V_n^i|\to0\). Suppose that on \(\mathcal A_n^i\)-measurable \(G_n^i\) with probabilities tending to one the conditional law of \(V_n^i\) given \(\mathcal A_n^i\) dominates \(c\nu_n\) as measures, \(c>0\) independent of \(i,n\), with one deterministic probability law \(\nu_n\) on \([-M,M]\) shared by all experiments. Every subsequence admits a further subsequence along which all observations converge in probability to one deterministic constant.

## Why it works

**CHECKED, quantitative form.** Let \(a_n=\int y\,d\nu_n\). Jensen and conditional integration give, separately in every experiment,
\[
 E|U-a_n|\le c^{-1}E|U-V|+2M P(G^c).
\]
The analogous bound for \(V\) costs one more \(E|U-V|\). Extract a convergent subsequence of the bounded numbers \(a_n\). No convergence of the conditional law itself is needed. For square loss, integration instead gives
\[
 E(U-V)^2\ge c\,E[1_G((U-a_n)^2+\operatorname{Var}_{\nu_n}Y)].
\]
This second version requires only second moments and is useful when the discarded set is small in squared amplitude.

**PROVED application.** In the interface problem an independent walk samples a landing. The paper compares inner *unoriented* records with a fixed incident edge label through annular separation and a positive chance of joining to exterior arms. It does not condition the comparison on the landing side. Two scales estimate the same absolute boundary reading, so the common share fixes its magnitude. A separate sign argument assigns the side. For a stopped landing with survival event \(A\) and record \(\mathcal G\), \(P(P(A\mid\mathcal G)<p)<\epsilon\) implies \(P(E)\le\epsilon+p^{-1}P(E\cap A)\) for record events \(E\). This permits transfer from completed paths to prefixes without asserting equality of their sampling laws.

## Limits

A private \(\nu\) for each exterior is vacuous. Whole-sequence convergence needs a separate identification of the common value. Rare discarded states may carry essentially all the variance of an unbounded observable. In the paper the height gap is a boundary mean, unrelated to a spectral mass gap.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, first test.** Apply the square-loss comparison only to the scalar reading of a putative slow mode one physical time later. A common component of its transition law can exclude such modes if enough of their squared amplitude lies in the good set. The [coverage note](../coverage/openai.md) gives the precise test, a counterexample to a probability-only shortcut and the missing input.
- **Three-dimensional Ising interface limits · ARGUED.** A possible test for deterministic local observables under two-scale conditioning. It needs a common minorant after conditioning on the exterior. No planar hookup estimate transfers automatically.
