---
name: Bilinear extension through one-sided simulators
does: Combines two one-sided simulators into a two-sided one without ever querying two auxiliary objects together.
use_when: A bilinear test is simulable against easy probes and a formal auxiliary object can leave the physical convex set.
kind: construction
field: Quantum nonlocality
status: proved
checked: CHECKED by Codex for the general mixing weights and the parity cancellation
source: https://arxiv.org/pdf/2612.41286#page=4 (Step 3, Lemma 1 and (29), pp. 4–5, Proposition 1 p. 4)
found: 2026-12-26
---

## Statement

**PROVED.** Let $p$ be a bilinear table-valued map. Suppose whole families of tables on $B\times P$, $P\times B$ and $P\times P$ have local shared-randomness simulations. For each target $N$ choose locally $b_N\in B$, $p_N\in P$ with $N=\tau b_N+(1-\tau)p_N$ for a common $\tau\in[0,1]$. Require $p'_N=(\tau b_N+2(1-\tau)p_N)/(2-\tau)\in P$. Then the full family of target pairs has a local simulator.

## Why it works

**CHECKED.** Mix $(b_N,p'_M)$, $(p'_N,b_M)$ and $(p_N,p_M)$ with probabilities $\tau(2-\tau)/2,\tau(2-\tau)/2,(1-\tau)^2$. Expansion gives $\tau^2$ on the two-auxiliary term, $\tau(1-\tau)$ on either mixed term, and $(1-\tau)^2$ on the easy pair. At $\tau=2/3$ the weights are $4/9,4/9,1/9$.

The source's $P$ consists of projective measurements with randomization and postprocessing. Its auxiliary objects need only simulate correctly against those probes. Under simultaneous sign reversal of a sampled frame and remote result, an even decoder part contributes just half its mean to either remote sign, while a linear odd part needs only single-coordinate correlations.

## Limits

The decomposition must be local and the branch law input-independent. The paper uses active dual witnesses, a separate near-collinear argument and a rational covering computation to prove availability. I did not replay the boxes or certify its headline threshold.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. Try a bilinear two-boundary pairing with one boundary in a class of tractable positive probes. Kill it if the resolution depends on the opposite boundary or its coefficients acquire a total variation cost growing with area. The mixture does not retain strict cancellation automatically.
