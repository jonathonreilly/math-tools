# What a thin strip tells a slice observer

**CHECKED · hand derivation, finite cutoff.** A local switch of two replicas can fail for a reason unrelated to long range physical correlations. Even a sparse record of how bare links fit together can tell the observer which distant ends belong to the same sample. This note gives a threshold for one specified observation experiment. Only the discrete counting and bit identities indicated below have been formalized.

**CITED · sources of the question and the method.** The lane's library/gap-solve43-astra62.md, row 1334, equations (4)–(10), already decodes the **cover** of a periodic system with an unlabelled strip. It supplies the mixed-word Haar observation and a sharper moment method. Here both histories have the *same* period. The hidden variable is a permutation of displayed ends. I use an alternative reflection estimate, [the toric-code paper](https://hexagonmath.org/2612.05712v1) §§3–5 for disjoint runs of erasures, and [the Ising paper](https://hexagonmath.org/2612.05729v1) §§1–3 for the question of what a local swap can preserve. I make no claim of priority.

## The observation experiment

**CHECKED.** Use a four-dimensional even periodic rectangular lattice, all sides at least four, with time period $2n$. Haar links have density proportional to
$$\exp\left\{-\beta\sum_p a(U_p)\right\},\qquad a(g)=1-\tfrac12\operatorname{Re}\operatorname{tr}g,\qquad g\in SU(2).$$
Draw two independent histories. Display their spatial slices at 0 in sample order and at $n$ in sample order reversed if a fair independent bit $B$ equals one. Call this full display $O$. All bits below add modulo two.

Pick distinct spatial axes $i,u$. Take the $i$-directed link starting at each vertex of a grid $0\le u\le w,\ 0\le t\le n$, with the other coordinates fixed, $1\le w< L_u-1$. Each edge of the grid gives one plaquette spanning its two $i$-links. For every grid link pair (the two copies of one $i$-link) choose a private ordering by a fair coin, independently. Let $z_v$ be the position, 0 or 1, of sample one in that order. Ties of link values have probability zero. For a plaquette, partition its four unordered pairs of link values into two words, one value per pair in each word, with the usual inversions. Among the eight choices up to exchange, minimize the sum of their actions $a$. Resolve ties by a fixed measurable rule on the unordered data before using the private coins.

The transcript $T$ contains only the following.

- For every bottom vertex report $z_v$. For every top vertex report $z_v+B$. These are the positions of the first **displayed** link in the local order.
- Retain each grid edge independently with probability $1-\epsilon$, independently of everything else. Report the retained set. On each retained edge $e=vv'$ report one bit, the parity of the positions of the two $i$-links in either minimizing word. It equals $z_v+z_{v'}+E_e$, where $E_e$ is the error relative to the true pairing. The error is fixed given the histories, independent of the private coins. No group elements or ordering coins are reported in $T$.

In particular $T$ can be generated from $O$, unordered interior link pairs on this strip, and fresh coins. It uses no knowledge of $B$ beyond the displayed ordering.

## Two bounds for the same transcript

**CHECKED, with CITED percolation inputs below.** For fixed $\epsilon<1/2$ choose $s>0$ so that
$$\chi_s=\sum_{x\in\mathbb Z^2}e^{s|x|_1}\mathbb P_\epsilon(0\leftrightarrow x)<\infty$$
for independent bond percolation. There is a function $q_\beta\to0$ independent of the periods such that, when $b=8e^s\chi_s q_\beta^{1/16}<1$, a decoder from $T$ alone satisfies
$$\mathbb P(\widehat B\ne B)\le \frac{n\chi_s e^{-s(w+1)}}{1-b}.\tag{1}$$
For **every** $\epsilon\ge1/2$, every $\beta$, and every decoder from $T$ alone,
$$\mathbb P(\widehat B=B)\le \tfrac12+\tfrac12\,2^{-\lfloor n/(w+1)\rfloor}.\tag{2}$$
Thus on logarithmic strips there is an actual threshold for this experiment. For any fixed $A>0$ and $\epsilon<1/2$, taking $w=\lceil(A+1)\log n/s\rceil$ gives error $O(n^{-A})$ uniformly once $b\le1/2$. This is asymptotic and requires room in the transverse period. The constants need not be useful at accessible cutoffs.

### A bound for simultaneous local mistakes

**CHECKED.** Color edges by direction and both parities of their lower endpoint, giving eight classes. Within a class plaquettes are vertex-disjoint and have the same orientation and anchor parity in all four directions. For any $k$ edges in one class,
$$\mathbb P(E_e=1\text{ for all }k)\le q_\beta^k.\tag{3}$$
Here are details to keep the dependence between Wilson plaquettes explicit.

First bound rough plaquettes in a **single** history. For a set of $j$ such faces use the event $a(U_p)>\delta$. Regard each face as a face of the unit four-cube at its anchor. Extend the chosen position of the face to every cube by reflecting across integer coordinate planes. All requested faces occur at their anchors because the parities agree. If $N$ is the number of cubes and $F(S)$ is the probability of the prescribed events in cubes $S$, then
$$F(S)\le F(\text{all})^{|S|/N}.$$
Indeed reflection through a pair of opposite site planes splits the torus into two identical halves conditional on the links in those planes. Every plaquette lies in one closed half. Its action is reflection invariant with link inversion when necessary. Cauchy–Schwarz bounds the square of $F(S)$ by the product for the two patterns obtained by reflecting each half into the other. Divide by the corresponding powers of $F(\text{all})^{1/N}$. If the largest ratio were greater than one, choose a maximizing pattern containing a largest full rectangular subbox of marked cubes. It is nonempty and has some incomplete side. Reflect from the end of that side using the half containing its last layers. Both reflected patterns maximize by the inequality. The chosen one enlarges a side of length $l$ to $\min(2l,L)$ in period $L$, a contradiction. For a zero denominator first add a positive constant to each event indicator and pass to the limit.

All marked cubes require at least $N/4$ distinct rough plaquettes since a face is incident to four cubes. The partition integral in this normalization is at least $(c\beta^{-6})^N$ for $\beta\ge1$, by restricting all $4N$ links to radius $\beta^{-1/2}$ around the identity. Each ball has Haar mass at least $c_1\beta^{-3/2}$ and each of $6N$ plaquette actions is at most $8/\beta$ by the angle triangle inequality. Consequently the joint rough cost is at most $R^j$ with $R=C\beta^6 e^{-\beta\delta/4}$. The chance that at least one of two histories is rough on each of $j$ specified faces is at most $(2R)^j$ by their independence and a union over assignments.

On a face with both actual actions at most $\delta$, a wrong choice requires a mixed word with action at most $2\delta$. Any nonconstant assignment changes sheets at a corner. A Haar gauge rotation at that vertex on one sheet appears exactly once in the mixed word and leaves both actual actions invariant. The mixed word is Haar under that rotation. The angle density $(2/\pi)\sin^2\theta$ and $1-\cos\theta\ge2\theta^2/\pi^2$ give cap probability at most $C_2\delta^{3/2}$. Use one word from each of seven false complementary pairs. The rotations for disjoint faces can be averaged independently while preserving **all** roughness events. Splitting the faces by roughness proves (3) with
$$\delta=\beta^{-1/2},\qquad q_\beta=\min\{1,\,2R+7 C_2\delta^{3/2}\}.$$
For an arbitrary set of $r$ required errors use its largest color class to get $q_\beta^{r/8}$. No independence of the errors was used.

### Decoding below half erasure

**CHECKED.** Minimize the number of wrong retained parities over vertex bits and one proposed top flip, imposing both reported boundary rows exactly after that flip. Suppose the minimizing flip is wrong. The difference from the true vertex labels is zero on the bottom and one on the top. Draw a dual edge across each change. Each internal square has even degree and each side boundary has an odd number of ends. Hence there is a simple dual path from the left to the right. Its horizontal displacement is $w+1$, including the two edges to exterior leaves.

Toggle the fitted vertex bits across this path and change the top flip. This is feasible because the crossed-edge indicator has even sum around each square and so integrates on the rectangle to a vertex bit, constant on each horizontal boundary, opposite on the two. Exactly the path relations change, all toward the true labels. If $k$ path edges were retained, at least $k/2$ of those reported parities must be in error, by minimality. For any specified distinct $k$ edges this costs at most $2^k q_\beta^{k/16}$ by (3) and a union over subsets.

Encode a path by the starting row, the $k$ directed retained steps and the displacements of its $k+1$ intervening erased runs, allowing zero length. Keep only codes with distinct retained steps as undirected edges until after bounding the errors. For each code, erased connections have disjoint edge witnesses by simplicity. Drop the requirement that the other edges be retained. **CITED.** The van den Berg–Kesten inequality bounds the remaining erasure probability by the product of the infinite-plane connection probabilities for the displacements. Subcritical exponential decay gives finite $\chi_s$. Both inputs are specified in [§§2–4 of the toric-code source](https://hexagonmath.org/2612.05712v1). Erasures are independent of Wilson errors. Multiply by $e^{-s(w+1)}e^{s(k+\sum|\Delta_j|_1)}\ge1$ and then sum freely. The factors are $n$ choices of row, $4^k$ step directions, $\chi_s^{k+1}$ from the runs and the error bound above. Summation gives (1), including the all-erased case $k=0$.

### Why the threshold is sharp for the bits

**CHECKED.** If no retained path joins top to bottom, change $B$ and invert all private orderings on components touching the top. The transcript is unchanged and the coins remain equiprobable, even for fixed underlying histories. A vertical retained crossing needs one in each of $\lfloor n/(w+1)\rfloor$ edge-disjoint rectangles of width $w$ and height $w+1$. Ignore horizontal boundary edges in each. At density one half the crossing probability is one half. The complementary event is a horizontal dual crossing of missing edges and the dual rectangle rotates to the same graph, with the two boundary rows wired separately for the crossing test. At smaller retention it can only decrease. Independence gives (2). The involution need not preserve the actual display $O$, so (2) has no implication for $O$ given together with $T$.

## Consequence for the gap search

**ARGUED using (1).** With $M_D=E[(-1)^B\mid D]$ for data $D$, any decision with error $p<1/2$ gives $E M_D^2\ge(1-2p)^2$ by correlation and Cauchy–Schwarz. Thus enlarging the observer from $O$ to $O$ plus an unordered strip, then using its entire prediction variance as an upper bound, gives a bound approaching one. The desired budget in [the ledger](../../../coverage/2026-12-22.md) is $1/1501$ per axis. This rules out that upper bound even with independent thinning below half on the specified comparison bits. It gives **no lower bound** on the variance for $O$ alone. To use such a strip one must integrate away frame data or retain cancellations in the conditional projection. The same leakage mechanism works for circle-valued links with a different cap exponent. It cannot prove a nonabelian gap.

**CHECKED · formal scope.** [Strip.lean](../../../work/2026-12-22/b04/Strip.lean) verifies the retained-cost count, the eight-class arithmetic and the bit flip identity. The lattice topology, the probabilistic bounds, the Haar and reflection arguments and the transfer to the display are by hand. No claim of a formal Wilson theorem is made.
