---
name: Triangular coding with separated tails
does: Embed the product of countably many integer groups as a closed subgroup with prescribed eventual size and pairwise separation for every nonzero codeword.
use_when: Later coordinates are unrestricted in size and sign and must never cancel a first difference far out.
kind: construction
field: Big mapping class groups
status: proved
checked: Codex checked the residue argument with unbounded signed tails, the inverse map and its closed image.
source: [Normal cores of quasiconformal subgroups of big mapping class groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.39/quasiconformal-normal-cores.pdf) · §4 Lemma 4.1, equations (6)–(8), pp. 8–9, and Proposition 3.4
found: 2026-12-29
---

## Statement

PROVED arithmetic part. Use the product topology on $\mathbb Z^{\mathbb N}$, indices starting at one. Given any finite real thresholds $H_j\ge0$ and integer $b\ge0$, choose positive integers $N_j>H_j$ with $N_j(j+1)^j\mid N_{j+1}$. Put $n_j(x)=0$ for $j\le b$, otherwise
$$n_j(x)=N_j\sum_{s=1}^{j-b}(j+1)^{s-1}x_s.$$
This is a closed topological group embedding. For each $x\ne0$ and all sufficiently large $j$, $|n_j(x)|\ge N_j$ and $|n_l(x)-n_j(x)|\ge N_j$ simultaneously for every $l>j$.

## Why it works

CHECKED. For the first nonzero input $x_t$ take $j\ge b+t$ and $j+1>|x_t|$. Modulo $(j+1)^t$, $n_j/N_j$ retains precisely the nonzero residue $(j+1)^{t-1}x_t$. Every later output divided by $N_j$ has zero residue. Both differences are integer multiples of $N_j$. Row $b+s$ recovers $x_s$ from earlier entries since its diagonal coefficient is nonzero. A converging output sequence stabilizes coordinate by coordinate, hence so does the input, proving closedness.

PROVED application. Take these as twist exponents on a locally finite pants decomposition. In a layer of maps with finitely many images per curve, choose $H_j$ above twice the relevant intersection maxima. A crossing image then violates the twist bound using $|n_j|$. A permutation of distant cuffs violates it using $|n_l-n_j|$. Proposition 3.4 arranges that fixing almost all cuffs detects finite-type support.

## Limits

The threshold index depends on the input. No uniform onset is possible for arbitrarily delayed first differences. I did not verify the classification of quasiconformal subgroups or the entire pants construction.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. These rapidly increasing coefficients and nonuniform onset conflict with fixed-scale error control.
