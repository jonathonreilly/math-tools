---
name: Conditional cost composition for query adversaries
does: Multiplies output-conditioned mean witness costs through independent Boolean blocks with only one final trimming loss.
use_when: Worst-case vector costs are large on rare inputs and trimming separately at every depth is too costly.
kind: bound
field: Quantum query complexity
status: proved
checked: CHECKED by Codex for the indicator constraint, conditioning and output rescaling
source: https://arxiv.org/pdf/2612.41299#page=9 (§2, Lemmas 2.2–2.3, pp. 9–10, §3.2, Lemmas 3.3–3.4 and Proposition 3.5)
found: 2026-12-26
---

## Statement

**PROVED.** A witness for a partial Boolean function $f$ on strings assigns vectors $u_{x,i}$ with $\sum_{i:x_i\ne x'_i}\langle u_{x,i},u_{x',i}\rangle={\bf1}_{f(x)\ne f(x')}$. Its cost at $x$ is $\sum_i\|u_{x,i}\|^2$. Let independent identically distributed blocks $X_j$ lie in the domain of $f$, and $Y_j=f(X_j)$ form an input to $g$ almost surely. Suppose each attainable output of $f$ has conditional expected cost at most $q_f$, and each attainable output of $g$ under this induced law has cost in conditional expectation at most $q_g$. Then the composition on this support has a witness with conditional expected cost at most $q_fq_g$ for either attainable output.

## Why it works

**CHECKED.** Use $v_{y,j}\otimes u_{x_j,i}$ for bit $i$ of block $j$, where $v$ witnesses $g$. The inner sums vanish for equal child outputs and are one for unequal ones. Given the entire output vector $Y$, each block retains its law conditioned on $Y_j$ alone. Average the resulting cost bound a second time. Costs $a,b>0$ by output can first be balanced at $\sqrt{ab}$ by scaling the two sets of vectors by $(b/a)^{1/4}$ and its reciprocal.

After all levels, remove the fraction $\epsilon$ above the Markov threshold $q/\epsilon$ for final mean cost $q$. **CITED** the worst-case adversary theorem gives bounded error with $O(q/\epsilon)$ queries on that promise, for fixed algorithmic error.

## Limits

The same-output zero constraint is essential inside a composition. It can be enforced for binary inputs by adjoining the label $x_i\oplus f(x)$ to vectors already valid across outputs. Dependence can break the conditional bound. I did not reprove the algorithmic theorem or XOR amplification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Adjacent slabs share boundary variables and one exceptional set can carry an entire spectral mode.
- Optimal exponent in classical simulation of quantum queries on most inputs (2026-12-26) · PROVED use in this paper to cross exponent two. Optimality is not claimed.
