---
name: High cut entropy with rapid loss of memory
does: Construct positive Markov kernels with arbitrarily convincing finite entropy tests and a trivial tail.
use_when: State counts grow and one-step near-isometries need not compose.
kind: counterexample
field: Probability and information theory
status: proved
checked: CHECKED by Codex on singular directions, refresh factors and the integer trace bound
source: https://hexagonmath.org/2612.07446v1 §5, growing alphabets theorem and block comparison
found: 2026-12-28
---

## Statement

PROVED. Fix integers $d\ge2,k\ge0$, $\eta>0$, finite integers $F_i>i$, tolerances $\delta_i>0$ and finite orders $a_i\ge2$. There are strictly positive transitions with uniform marginals on increasing finite alphabets of sizes $N_i$. Centered conditional expectation forward has $k$ singular values $1-1/N_i$ and the remaining input singular values $(1-1/N_i)/\sqrt d$. The sum of $1-(1-1/N_i)^2$ is below $\eta$, yet the centered product from $i$ to $j$ has norm at most $d^{-(j-i-1)/2}$ and the future tail is trivial.

For every $i<j\le F_i$, append any finite observations preserving the endpoint law and partition variables into two sides separating the endpoints. For the entrywise square root $C$ of the resulting probability table the Rényi entropy in bits of the squared singular values is at least $\log_2 N_i-\delta_i$ for every order in $(0,a_i]$.

## Why it works

Put $h=k+1$, $E_i=[h]\times B_i$, $B_i=[h]\times K_i$, $K_{i+1}=B_i^d\times L_{i+1}$. Run a step backwards from uniform. With probability $1/N_i$ refresh uniformly. Otherwise take the next state's second color for the earlier first color and pick a uniformly random entry of its array for the earlier $B_i$. Bayes gives the forward law. Averaging $d$ independent entries multiplies the conditional-mean-zero part's squared norm by $1/d$ before refresh. The output ignores the new first color, so the next step contracts the entire image.

For $D=d^{j-i}$ unfolded positions, two distinct positions hit prescribed states with probability at most $h/N_i^2$. Refresh probability is at most $2/N_i$ when $N_{i+1}\ge N_i^2$. Thus the endpoint square-root Gram has diagonal $1/N_i$ and off-diagonals bounded by $(h+3)D/N_i^2$. In any refinement bound each cyclic trace product of blocks by the product of their Frobenius norms. These norms recover the endpoint table's square roots. Comparing to identity plus a constant matrix gives
$\operatorname{tr}((CC^*)^r)\le N_i^{1-r}(1+((h+4)D)^r/N_i)$.
Take $r=\lceil a_i\rceil$, choose $N_1>4/\eta$ and use sufficiently large auxiliary sets so that $N_i\ge ((h+4)d^{F_i-i})^r/(2^{(r-1)\delta_i}-1)$ and the squared growth rule holds. Use monotonicity in order.

## Limits

CHECKED the shrinking subspace and trace comparison. The horizon and order are prescribed before alphabet growth. The bound does not cover infinite Rényi order. The process is time inhomogeneous.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, falsifier. Use it to reject a proposed gap criterion based solely on unclassified finite-order entropies or slowly changing leading singular values. First check if the proposed criterion additionally requires one fixed self-adjoint transfer operator, which defeats this example.
