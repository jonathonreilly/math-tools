---
name: A moving conditional predictor has bounded total error
does: Sum the squared losses of all one-step predictions of a common global observable along a Markov chain.
use_when: Many translated separating surfaces are available but the observable depends on both sides.
kind: bound
field: Critical dynamics
status: proved
checked: CHECKED by Codex via orthogonal reverse differences and a telescoping square.
source: https://doi.org/10.5281/zenodo.25650533 §6.2, pp. 10–11
found: 2026-12-26
---

## Statement

**PROVED** within a conditional moving-surface argument. **CHECKED** general form. Let $X_1,\ldots,X_q$ be a Markov chain, append a constant $X_{q+1}$ and take any centered real $h\in L^2$ on the same space. Put $p_j=\mathbb E[h\mid X_j]$, $z_j=\mathbb E[p_j\mid X_{j+1}]$. Then
$$
\sum_{j=1}^q\|p_j-z_j\|_2^2\le4\|h\|_2^2 .
$$
The same upper bound controls the sum of squared optimal prediction errors for $p_j$ from any information including $X_{j+1}$. The assertion also holds conditionally under a conditional Markov law with conditional centering.

## Why it works

**CHECKED.** $d_j=p_j-z_j$ has mean zero given the entire later chain, even if $h$ is not adapted. Thus the $d_j$ are orthogonal. Moreover
$$
2\langle h,d_j\rangle=\|p_j\|^2-\|p_{j+1}\|^2+\|d_j\|^2+\|p_{j+1}-z_j\|^2 .
$$
Sum and apply Cauchy–Schwarz to $\sum d_j$. In the paper an anchored family of bands makes the moving family a chain. Averaging positions spaced $8r$ over a displacement interval of length $d/500$ gives an error at most $16000(r/d)\|h\|^2$ when the next observation lies outside the tested neighborhood.

## Limits

An exactly conserved hidden sign gives zero error and no decay. This bounds how much changes, without bounding what remains. No mixing or ferromagnetism is needed for this part. I did not check the paper's full random-surface construction.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED for a finite periodic nearest-slice positive kernel. Pin one slice, order the remaining slices along the open arc and factor the density at each separating slice. This gives the conditional Markov hypothesis. Subtract the pinned conditional mean of a square-integrable loop observable. Some position then costs at most $4/q$ of its conditional variance, independent of the cutoff. Sum in an orthonormal basis for a separable Hilbert-valued observable, then integrate out the pin before choosing the position. This yields one common position for the entire mean-square budget. ARGUED, open for placing a separator in the [trace test](collar-words.md). The estimate gives no bound on the projection onto that separator.
- **CHECKED failure as a standalone test.** On two states let $U$ average both states and $T_D=U+(1-D^{-2})(I-U)$ for $D\ge3$. These strictly positive reversible kernels satisfy the predictor bound even on a pinned periodic path. Yet with $s=(1-D^{-2})^D\to1$ the single-axis defect is $\log((1+s)^2/(1+s^2))\to\log2$. Rapidly increasing the number of predictors alone cannot force small trace loss.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 3 trials. (1) Tilt by information beyond a cut, use the same replacement in two samples and test only after dropping the rejected part, (94). Outcome: PROVED under the inputs with a local exceptional term and its posterior average. FAILED with every coefficient at most one because a large signed value on the exceptional set can cancel the conditional mean. (2) In one block interchange missing and observing a rim after moving the conditional expectation to a common endpoint square, (101)–(106). Iterate with each previous mask empty on the right. Outcome: PROVED under the inputs stretched exponential decay of the additional prediction from the end section, (100). FAILED to get a pure exponential from (105), since the posterior exceptional probability can depend on all future masks. (3) Carry the mass times the conditional standard deviation through a missing or observed ring. Use its loss to bound how much conditional second moment can move onto the rejected readings, (117)–(123). Outcome: PROVED under §26.1 exponential decay (116) in place of the block estimate's stretched exponential. The additional gain is over observed sides and independent rings. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
