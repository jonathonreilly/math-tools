---
name: Encoding incidence and multiplicity with Gaussian signs
does: Construct mixing factors whose cubic spectral component has prescribed multiplicity and whose factor maps encode graph embeddings.
use_when: One needs to change a dynamical invariant without changing most of the spectrum.
kind: construction
field: Ergodic theory
status: proved
checked: CHECKED the parity count, support nesting and sign reconstruction by hand. Gaussian lifting and the independent Rajchman support are cited inputs.
source: https://hexagonmath.org/2612.09690v1 §§2–4, graph encoding and cubic multiplicity propositions
found: 2026-12-29
---

## Statement

PROVED. Choose a compact independent subset of $\mathbb R/\mathbb Z$ (no integer relation on distinct members) carrying an atomless probability with Fourier decay to zero. On disjoint positive-measure compact pieces use symmetrized normalized restrictions $\sigma_a,\sigma_b,\sigma_c$. For any measurable even $m$ on the support of $\sigma_c$ taking values $1,2,\ldots,\infty$, one obtains a mixing Gaussian factor $C_m$ of common singular maximal spectral type with multiplicity $m(z)$ at $x+y+z$ for $\sigma_a\otimes\sigma_b\otimes\sigma_c$ almost every triple. All its other nonconstant multidegrees present have infinite multiplicity almost everywhere. $C_m$ is a factor of $C_n$ exactly when $m\le n$ almost everywhere.

## Why it works

Use real Gaussian coordinates with first chaos the functions $f(-t)=\overline{f(t)}$ in each indicated $L^2$ space, acted on by multiplication by $e^{2\pi it}$. For each $k\ge1$ take vertices of colors $a,b$ joined by a color-$c$ edge restricted to $\{m\ge k\}$, omitted if null. Attach to each center pendant paths of its own vertex color with full $c$ edges, one for each length in a separate infinite subset of the positive integers, disjoint across centers. Take the algebra fixed by independent vertex signs acting on edges by the product of endpoint signs.

CHECKED. Every monomial must have even total degree at each vertex including incidences. Degree $(1,1,1)$ selects just a cross edge and its endpoints. Independence of frequencies recovers the three colored frequencies from their sum almost surely. The number of summands is $\sum_k1_{m(z)\ge k}$. Other degrees can vary a pendant path or an even pair over infinitely many coordinates. Inclusion of supports gives factor maps and multiplicity forces the converse.

For general simple countable graphs with disjoint vertex and edge types, full vertices and nonzero edge restrictions, squares recover the Gaussian cover, cubics force the edge characters. CITED Gaussian lifting then reduces factor pullbacks to color-preserving injections carrying each edge support into its image.

## Limits

CITED Rudin for the starting set and the Gaussian joining and lifting results in §2. Overlapping spectral colors or frequency relations can break tuple recovery. A Gaussian factor need not itself be Gaussian.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Diagnostic for the scalar-to-full gap question. Higher-degree invariants can retain labels invisible in lower degrees. Test whether the proposed scalar observables generate the full invariant algebra before inferring a full gap. These examples concern Koopman spectra and give no SU(2) construction.
