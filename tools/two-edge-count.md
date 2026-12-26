---
name: Two-sided mode counting with different comparison operators
does: Lower-bound the spectral count inside an interval using separate squared perturbation costs at its edges.
use_when: One formulation has the right sign below a gap and its dual is better above it.
kind: decay-and-gaps
field: Spectral theory of photonic crystals
status: proved
checked: CHECKED by Codex by subspace intersection and the two-polarization trace
source: https://arxiv.org/pdf/2612.41370 · Supplement pp. 16–19 of PDF, (S9)–(S15), (S27)–(S33)
found: 2026-12-26
---

## Statement

**PROVED** in Bloch fibers. **CHECKED** finite form. Let $H=T+W$ be finite Hermitian with $T$ diagonal, entries $t_i$, and $a<e<f<b$. Then
$$\#\{\lambda(H)\in(a,b)\}\ \ge\ \#\{e\le t_i<f\}
-\sum_{t_i,t_j\ge e}\frac{|W_{ij}|^2}{(t_i-a)(t_j-a)}
-\sum_{t_i,t_j<f}\frac{|W_{ij}|^2}{(b-t_i)(b-t_j)}.$$
Count multiplicity. The two sums may use different isospectral representations of $H$, replacing the free count by $\#\{t_i^{\rm upper}<f\}-\#\{t_i^{\rm lower}<e\}$.

## Why it works

**CHECKED.** Intersect $H\le a$ with $T\ge e$ (spectral subspaces). Its dimension is at least $N_H(\le a)-N_T(<e)$. Applying $(T-a)^{1/2}$ preserves dimension there and on the image the compression of $-(T-a)^{-1/2}W(T-a)^{-1/2}$ has Rayleigh quotient at least one. Its squared Hilbert–Schmidt norm pays for the dimension. Intersect $H\ge b$ with $T<f$ using the opposite sign to pay for $N_T(<f)-N_H(< b)$. Add. Only these two form inequalities are needed.

**PROVED** application. Below the Maxwell gap, eliminate longitudinal electric modes by a Schur complement, dropping a favorable negative term. Above, use the transverse magnetic curl equation to avoid that sign problem. Match nonzero frequencies including multiplicities and rescale by the corresponding permittivity means before adding. Bloch averaging unfolds the lattice. For unit directions $u,v$ the trace of $(I-uu^T)(I-vv^T)$ is $1+(u\cdot v)^2$ in dimension three.

## Limits

This obstructs a proposed empty interval. A nonpositive right side proves nothing. Infinite-dimensional use needs finite counts and summable costs or justified limits. I did not certify the numerical constants in the logarithmic bound or the optimized glass band gap.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), useful falsifier.** For a proposed weak-field comparison with a massless operator, count free transverse modes in a fixed physical energy window. If both costs are smaller in sum than that count, the proposal forces surviving modes there. For a gap contradiction use windows strictly above zero and below the proposed gap and prove that modes survive reconstruction. Check the ultraviolet tail before estimating constants. In four momentum dimensions a scalar cost with unsuppressed fixed shift already has radial tail $p^3dp/p^4$, logarithmically divergent. No Wilson comparison has been supplied.
