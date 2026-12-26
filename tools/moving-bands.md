---
name: Scanning a collar with scheduled and adaptive moves
does: Make splitting rare for each fixed interaction while giving every current split a definite chance to be repaired.
use_when: Entropy gain is sampled conditionally on the current partition while energy cost depends on unconditional split probabilities.
kind: multiscale
field: Quantum area laws
status: proved
checked: Codex checked the separation, ancestry count and integrated selection in the stated strip version. The full replica estimates were not replayed.
source: OpenAI math, [§9, moving partitions and probability estimates](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/08-scanner.tex#L19-L337), [§9, selecting one interpolation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/08-scanner.tex#L340-L533)
found: 2026-12-22
---

## Statement

**PROVED · Strip version.** Use a finite subgraph of the square grid with integer row depth changing by at most one per edge. Take at most $n$ sites per row, and at most a fixed number of labeled interactions per site, each assigned its graph ball of radius $r=\lceil C\log^2 n\rceil$. Take $m=\lfloor n^\mu\rfloor$, $D=\lceil n^\kappa\rceil$, $0<\kappa<\mu<1$, and $K\ge1$ at most polynomial in $n$. Work in rows $1,\ldots,8Km$. In band $g=0,\ldots,K-1$ choose an independent uniform $u$ from $0,\ldots,m-1$. With $b=8gm+u$, initially assign depths $\le b+m$ to the near side and $>b+5m$ to the far side. The rest are unassigned. Each band has its own partition. A ball splits if it meets two classes there.

Run $nm$ pairs of rounds in parallel across bands.

1. Advance one scheduled slot in the middle, alternating near and far by pair. Order from each end by rows padded to $n$ slots. Consume even blanks and assigned slots. Assign a fresh site to that side.
2. Pick a fair side independently per band. Measure depth toward the middle from that side, reversing the sign on the far side. With $j$ the next incomplete scheduled row in this orientation, list anchors in $[j-r,j+D]$ with label multiplicities, padded to $M=\lceil C_1nD\rceil$ slots for a sufficiently large fixed $C_1$. Sample a uniform slot. If its ball meets both the chosen side and unassigned sites, assign the unassigned part to that side.

For large $n$, at every fixed round a particular interaction splits with probability $O(D/m)$. At most $O(KnD)$ split in any history. With probability $1-O_A(n^{-A})$ for every fixed $A>0$, at **all** adaptive rounds the current pre-move history gives each split term conditional selection probability at least $1/(2M)$. These conditional probabilities use the original transition law.

## Why it works

**CHECKED.** Assigned sites lead their scheduled row by at most $D+r$. Even after all fills, each side advanced by only $m/2+O(1)$ rows. The relevant front strips of different bands and sides remain disjoint. A given anchor can split only for $O(D)$ offsets, since the nominal row depends on the schedule and the initial offset alone. The affected rows give the count.

For a lead above $D/2$, follow first assignments backward to an already assigned predecessor in each selected ball. There are $s\ge cD/r$ such moves. Since one scheduled row advances every $O(n)$ rounds, they lie in the last $O(nrs)$ rounds. For fixed endpoint and time there are at most $\binom{\lceil Cnrs\rceil}{s}(Cr^4)^s$ choices of times, anchors and predecessors. Conditional probabilities multiply to at most $(2M)^{-s}$. Union bounding over polynomially many endpoints and times costs at most $\operatorname{poly}(n)\sum_{s\ge cD/r}(Cr^5/D)^s$. With smaller lead, every split anchor lies on the relevant list.

**CHECKED · Using both estimates.** If a potential increases at derivative at least $\gamma Q_j(p)-e_j(p)$ in adaptive round $j$, and at least $-e_j(p)$ otherwise, with $Q_j,e_j\ge0$, $\gamma>0$, continuous interpolations with integrable derivatives giving the increments and matching endpoints, total increase $\le B$ and $\sum\int_0^1e_j\le E$, some adaptive round and $p\in[\epsilon/2,\epsilon]$, $0<\epsilon\le1$, have $Q_j(p)\le 2(B+E)/(\gamma nm\epsilon)$. The paper takes $Q_j$ to be a weighted conditional entropy cost over good histories. Conditional sampling gives the derivative. The unconditional split probability supplies another small factor in the energy bound at that same parameter.

## Limits

**CHECKED.** Letting successful early assignments accelerate the schedule invalidates the offset argument. The estimates concern classical history probabilities before a change of state. An arbitrary reweighting or conditioning on future success can ruin them. Entropy and energy must sample the same intermediate states.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Scan a collar for a cut with small information between opposite slices. First check that the same conditional laws occur in the information derivative and the Wilson comparison. A loss proportional to transverse volume after summing over local terms would defeat the application.
- **ARGUED · Three-dimensional area law (2026-12-22), open.** Replace the row size by a surface area and count anchor and predecessor choices in three dimensions. Test whether multiplying the squared split costs by the larger number of terms still gives a gain.
