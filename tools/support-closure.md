---
name: Uniform angular repair of a slack polygon support
does: Rule out any slack side height by correcting closure through two phase directions at small perimeter cost.
use_when: A difference polygon is nearly regular but its selected signed half must still close exactly.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED by Codex by the sign-change count, singular-value bound and a large-size analytic substitute for the seed.
source: https://doi.org/10.5281/zenodo.25650444 §§2–6, pp. 2–4 · https://doi.org/10.5281/zenodo.25650936 §3, p. 3 for the substitute sign word
found: 2026-12-26
---

## Statement

**PROVED.** For $n=2^s\ge128$, among simple polygons with at most $n$ sides and perimeter one, every maximum of minimum width is convex with $n$ extreme vertices and no parallel sides. Every side height equals that width. At most one optimizing shape up to congruence occurs for a given labeled signed word. The uniform rank estimate below needs no comparison certificate.

## Why it works

**PROVED.** Normalize width to one and minimize perimeter. For the difference polygon $P-P$ with $n$ unoriented directions write $t=\pi/n$, $u_j=c_j e^{i(jt+z_j)}$, $c_j=\pm1$, $c_{j+n}=-c_j$, $z_{j+n}=z_j$, $d_j=t+z_{j+1}-z_j$, $h_j=1+y_j\ge1$, $a(d)=\tan(d/2)$. Choose one edge of each opposite pair by its sign. Its length is
$$
\ell_j=\sum_{k=j\pm1}\frac{h_k-h_j\cos d_{\min(j,k)}}{\sin d_{\min(j,k)}}
$$
using lifted adjacent integer indices and periodic gaps and supports. Require $F=\sum_{j=0}^{n-1}u_j\ell_j=0$ and positive lengths and gaps. The perimeter of $P$ is $\sum_j(h_j+h_{j+1})a(d_j)$.

**CHECKED.** At zero phases and slack, column $j$ of $D_z F$ is
$$
a'(t)e^{ijt}[(c_{j-1}-c_j)e^{-it}-(c_{j+1}-c_j)e^{it}].
$$
An odd number of gaps change sign. One change puts all selected edges in a semicircle and prevents closure. At least three changes touch four or more indices. A nonzero column direction is indexed modulo $n$ by $j-1,j+1$ or $j+n/2$. At most three columns have any one direction. Two nonparallel columns have lengths at least $4/n$ and angular sine at least $2/n$, giving smaller singular value at least $8/(\sqrt2 n^2)>5/n^2$.

**PROVED.** A competitor within $n^{-11}$ of $2na(t)$ excludes missing directions and bounds deviations by convexity. The Jacobian at an optimizer still has smaller singular value $>4/n^2$. Decrease one positive slack at unit speed. Its closure derivative costs at most $2n$, hence the implicit phase correction has speed at most $n^3/2$. The perimeter phase gradient is below $25/n^6$, leaving net derivative $<-2/n+25/(2n^3)<0$. A strictly convex Lagrangian in centered gaps yields uniqueness per word.

## Limits

The paper uses a finite sign-word enclosure at 128 which I did not replay, then doubles it by $C_{2n}(X)=(1-X)C_n(X^2)$. **CHECKED** alternate starting range. For $s\ge17$ the binary product from [paired closure](paired-closure.md) has residual at most $2^{2s-s(s+1)/2}<10^{-5}n^{-6}$ using $\pi<4$. At $s=17$ the ratio to $n^{-6}$ is at most $2^{-17}$ and decreases. Use the source's angular correction at zero slack, not the unit-length pair repair, to get its competitor. I did not check every perturbation bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Counting independent columns is useful only after quotienting gauge directions. A closing derivative with a singular value tending to zero in lattice units fails a uniform test unless the objective gradient decays faster.
- Exact maximum width for powers of two (2026-12-26) · ARGUED, open. Compare the best signed words through their constrained minimum perimeters. Uniqueness per word does not rank the words.
