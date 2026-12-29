---
name: Two marginal costs for a whole removal path
does: Couple a random chain of legal deletions to prescribed level laws using the forward and backward degree biases.
use_when: The number of available deletions fluctuates and the remainder need not admit any completion.
kind: comparison
field: Random graph enumeration
status: proved
checked: CHECKED by Codex by a joint sampling construction including histories that have already failed.
source: https://doi.org/10.5281/zenodo.25650699 Lemma 10.1, pp. 21–22 · https://doi.org/10.5281/zenodo.25650707 Lemmas 6.1–6.2, pp. 20–21 · https://doi.org/10.5281/zenodo.25650718 §11.1
found: 2026-12-26
---

## Statement

**PROVED** for regular factors. **CHECKED** finite formulation. Take layers $S_0,\ldots,S_m$ with finite nonempty sets of directed incidences between successive layers, allowing parallel incidences. Write $A_i,B_i$ for the source and target marginals of a uniform incidence at step $i$, and $\mu_i$ for desired layer laws. Start $G_0\sim\nu$ and choose an outgoing incidence uniformly at each step, declaring failure at a dead end. There exist $R_i\sim\mu_i$ with
$$
\Pr(\text{failure or some }G_i\ne R_i)
\le d_{\rm TV}(\nu,\mu_0)+
\sum_{i=1}^m [d_{\rm TV}(\mu_{i-1},A_i)+d_{\rm TV}(B_i,\mu_i)].
$$
The $R_i$ need not be independent. For uniform reference laws each term is half the mean absolute deviation of the corresponding degree divided by its mean.

## Why it works

**CHECKED.** Maximally couple the initial states. Given $R_{i-1}$ sample a coupled source with marginal $A_i$. Sample a fresh uniform incidence there and couple its target maximally to $R_i$. Use that incidence for the real chain when the sources agree and otherwise use a fresh uniform choice from the real state when possible. The real transition law is unchanged conditional on its past. Until a mismatch, all steps are legal. A union bound suffices.

**PROVED.** When removing an $e$-factor from a $j$-regular graph on $N$ vertices, incoming degree at $H$ is the number of $e$-factors of its complement, of degree $N-1-j+e$. Thus a single family of concentration bounds pays for both directions. Stop before either reference degree is too small and count that end in one block.

## Limits

A typical path gives a lower count by positivity. Rare high-weight paths can spoil an upper count. The separate entropy argument addresses this. I did not check the source concentration estimates in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open for a positive multiscale representation. Test one exact blocking step in both directions against the proposed reference measures. A persistent variation cost per step kills this union bound. Matching a few Wilson moments gives no such estimate.
