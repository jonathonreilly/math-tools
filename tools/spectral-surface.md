---
name: Surface energy from opposite spectral bands
does: Bound the Dirichlet cost of a spatial mask by the energy excess of any admissible one-body density.
use_when: A mask dominates a positive contraction and separates occupied from empty energies.
kind: bound
field: Mathematical physics
status: proved
checked: Layer integral and the transverse patch and translation tests (Codex, by hand)
source: https://hexagonmath.org/2612.08085v1 §2 Lemma 2.1 pp. 4–5
found: 2026-12-26
---

## Statement

PROVED. Let $h$ be minus nearest-neighbor adjacency on $\ell^2(\mathbb Z^d)$, $d\ge2$, $\mu$ in a compact subset of $(-2d,2d)$, $0\le D\le1$ a finitely supported multiplication operator, $0\le G\le D$. Set $e=h-\mu$, $p_0=\langle\delta_0,e_-\delta_0\rangle$ with negative part positive. For some $c>0$ uniform on that compact set,
$$\operatorname{Tr}(eG)+p_0\sum_xD(x)\ge c\sum_{\{x,y\}:|x-y|=1}(D(x)-D(y))^2.$$

## Why it works

CHECKED. At threshold $t\ge0$ put $P=1_{e>t},Q=1_{e<-t}$. Split $PDQ$ at $G$ and use $G^2\le G,(D-G)^2\le D-G$. Half its squared Hilbert–Schmidt norm is bounded by $\operatorname{Tr}(PG+Q(D-G))$. Integrating gives the left side. In normalized Fourier measure the lower bound is
$$\tfrac12\int|\widehat D(q)|^2\int\min(e_-(k),e_+(k+q))\,dk\,dq.$$
For small $q$ take a level point with $k_j=\pm\arccos(-\mu/(2d))$ aligned to the signs of $q$. The directional derivative along $q/|q|$ on a fixed patch is uniformly positive. A slab of width comparable to $|q|$ crosses with margin comparable to $|q|$, giving the square. Elsewhere zero would imply translation invariance modulo null sets of $\{e<0\}$. Each first Fourier coefficient is positive by permutation symmetry and negativity of the integral of $h(k)$ over this sublevel. Thus only zero translation is possible. Compactness and Parseval finish.

## Limits

The layer estimate is abstract, the Fourier lower bound uses this dispersion. It degenerates at band edges. The positive-temperature contour estimates were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. Try a multiplication mask in an invariant transfer Hilbert space. Kill a direct comparison if low-cost masks can commute with every spectral cut while still having nonzero proposed spatial gradient. The lemma gives a lower energy bound, so a separate upper budget would also be essential.
