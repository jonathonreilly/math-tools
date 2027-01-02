---
name: Four-spin singlet compression in two pairing bases
does: Bound the discarded channels of a filtered four-spin operator uniformly in spin while retaining the matrix of singlet amplitudes.
use_when: Two pairings of four equal spins occur with compatible endpoint rotations, or both pairing bases give nonnegative coefficients up to swaps.
kind: decay-and-gaps
field: SU(2) transfer operators
status: conditional
checked: CHECKED by Codex. Hand derivations and a correlated counterexample. Lean checked the finite scalar estimates, numerical margins and doublet coordinates. See Limits for scope.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-penneys-embedding.html — §§5–6, HR 2.19–23 and 3.32–38 for edge frames only. Extension of LIBRARY singlet-products.md (2026-12-26, sign motivation https://hexagonmath.org/2612.08089v1 §§2–3). Two-frame estimate derived here.
found: 2026-12-28
---

## Statement

**CHECKED extension of the library test.** The paper supplies the idea of resolving a diagram in orthonormal edge bases. The following estimate is my application. It removes the earlier leading-sign assumption for a restricted class of words, allows arbitrary intermediate strengths and covers all equal spins. The older three-pairing test is retained below.

For $d=1,2,\ldots$, take the $d$-dimensional irreducible unitary representation $V_d$ of SU(2). In
$$S_d=\operatorname{Inv}(V_d\otimes\bar V_d\otimes V_d\otimes\bar V_d)$$
use the two orthonormal bases $A,B$ defined below by pairing leg 1 with leg 2 or 4. Each basis has channels $k=0,\ldots,d-1$ of intermediate spin $k$. Channel zero means the paired singlet.

Let $K$ be a matrix of blocks $K_{ed}:S_d\to S_e$, allowing additional copy indices. In **both** the $A,A$ and $B,B$ frames require each block to have entrywise nonnegative real coefficients. Choose either basis at each input and output summand, independently. Let $H$ be $K$ multiplied on the two ends by diagonal filters in those chosen bases. Each filter has entry one at zero and entries of modulus at most $\eta^k$ at $k$, where $0\le\eta<1$. Let $G_{ed}$ be the zero-to-zero entries in the chosen frames and $J_L,J_R$ the isometries inserting these zero channels. For finite sums, or countable sums with $\|G\|_{HS}<\infty$,
$$
 |H_{ed}(i,j)|\le\sqrt{(2i+1)(2j+1)}\,\eta^{i+j} G_{ed},\qquad G_{ed}\ge0,
$$
$$
 \|H-J_L G J_R^*\|_{HS}^2\le (B^2-1)\|G\|_{HS}^2,\qquad
 B=\frac{1+\eta^2}{(1-\eta^2)^2}.
$$
At $\eta\le1/512$ the norm loss is at most $\|G\|_{HS}/200$. The comparison includes the multiplicity matrix $G$ in full. In a single block the retained operator has rank at most one.

**CHECKED Wilson example.** In any one $S_d$ take the normalized Haar average of the simultaneous action on legs $(1,2)$ or $(1,4)$ of $g,\bar g$ in the indicated representations, tilted by $\exp(\beta\,\operatorname{tr}_{2}(g)/2)$ with fundamental trace. Products and nonnegative sums of these averaged operators obey both positivity tests. For $\beta\ge1$, at least $14\beta$ repeats of one pairing at either end supply that end's filter with $\eta=1/512$. There is no length or coupling restriction inside the product (nonnegative couplings). This describes products of averages, with fresh integration for each factor.

**CHECKED relaxations.** Write $U_A(g),U_B(g)$ for the unaveraged pair actions on the full tensor space and $W_d$ for exchange of legs 2 and 4. There are two useful alternatives to the entrywise test.

1. With arbitrary endpoint choices one may use $K_{ed}=P_{ed}+Q_{ed}W_d$, where $P,Q$ each pass both tests. Such blocks are closed under finite sums with nonnegative coefficients and under composition. This includes one correlated factor with joint density $w(gh)$ relative to product Haar, where $w$ is a normalized Wilson weight, integrated against $U_A(g)U_B(h)$.
2. With output $A$ and input $B$ one may instead take the compression to $S_d$ of any probability average of $U_A(g)U_B(h)$, with **arbitrary dependence**. Here $G=1/d$ in that block. The reverse order works for the reverse choice. Nonnegative combinations with the same end frames are allowed. This second alternative is a test on a whole block. It does not assert closure under composition.

## Why it works

**CHECKED frames.** Use the Hilbert–Schmidt identification $V_d\otimes\bar V_d=\operatorname{End}(V_d)$. The standard SU(2) tensor product rule gives one summand of each dimension $n_k=2k+1$, $0\le k<d$. One can see the multiplicities by multiplying the torus character $\sum_{a=0}^{d-1}z^{d-1-2a}$ by its conjugate and grouping into the characters with highest weights $2k$. Let $P_k$ project onto that summand. In frame $A$ read a tensor $T_{abcl}$ as an operator with row $(a,b)$ and column $(l,c)$. In frame $B$ use row $(a,l)$ and column $(b,c)$. In either reading invariants are exactly the commutant of conjugation. Its orthonormal basis is $P_k/\sqrt{n_k}$ by Schur's lemma.

Let $F_{ik}=\langle A_i,B_k\rangle$. Re-reading $P_k$ from $B$ in $A$ gives the map
$$X\longmapsto\sum_\alpha T_\alpha X T_\alpha^*,$$
where $T_\alpha$ is any orthonormal matrix basis of the spin-$k$ summand. Indeed the entries are $\sum_\alpha(T_\alpha)_{al}\overline{(T_\alpha)_{bc}}$. The sums of $T_\alpha T_\alpha^*$ and $T_\alpha^*T_\alpha$ are both $(n_k/d)I$ by invariance and trace. The map acts by a real scalar on each spin-$i$ subspace. It is self-adjoint on matrix space because the spin-$k$ subspace is closed under adjoint by multiplicity one. Each scalar has modulus at most $n_k/d$ by operator Cauchy–Schwarz (write the map as a row of the $T_\alpha$, a diagonal array of copies of $X$, then the row adjoint). Thus
$$F_{0k}=\sqrt{n_k}/d,\qquad F_{i0}=\sqrt{n_i}/d,\qquad
 |F_{ik}|\le \sqrt{n_i} F_{0k}.$$
The second identity also follows by taking $T_0=I/\sqrt d$. The transpose has the same bounds.

**CHECKED main estimate.** Suppress summand indices. For output and input both $A$, expand $K^{AA}=F_e K^{BB} F_d^*$. Take absolute values only on the two outside changes of basis. The entry bound on $F$ gives $\sqrt{n_i n_j}$ times the entry $K^{AA}_{00}$. Interchange $A,B$ for the other case. For mixed frames use **two different expansions**,
$$
 |K^{AB}_{ij}|=|(K^{AA}F_d)_{ij}|
 \le\sqrt{n_j}\,K^{AB}_{i0}
 =\sqrt{n_j}\,(F_e K^{BB})_{i0}
 \le\sqrt{n_j n_i}\,K^{AB}_{00}.
$$
All pivots are nonnegative by the positive zeroth rows and columns. Multiplying by the filters and summing squares off $(0,0)$ gives the result since $\sum_{i\ge0}(2i+1)s^i=(1+s)/(1-s)^2$ at $s=\eta^2$. At $\eta=1/512$, $40000(B^2-1)<1$ by clearing denominators. No count of intermediate words occurs.

**CHECKED positivity.** In its own frame the paired average is diagonal. With eigenangle $\theta$ and $I_m=(2\pi)^{-1}\int_{-\pi}^{\pi}e^{\beta\cos\theta}\cos(m\theta)\,d\theta$, its spin-$k$ multiplier is
$$t_k=\frac{I_{2k}-I_{2k+2}}{(2k+1)(I_0-I_2)}=\frac{I_{2k+1}}{I_1}.$$
Use Haar radial density proportional to $\sin^2\theta$, character $\sin((2k+1)\theta)/\sin\theta$, and integrate the derivative of $\sin(m\theta)e^{\beta\cos\theta}$. The ratio is for $\beta>0$. At zero the multiplier is the singlet indicator. In the opposite frame each integrand acts on an operator by unitary conjugation on the first factor of its row space. Its average is positive on positive operators and preserves the commutant by class invariance. Coefficients against the positive $P_i$ are therefore nonnegative. Matrix products and nonnegative sums preserve this in each frame.

**CHECKED filter bound.** As in LIBRARY class-purity.md, $I_m$ is a convolution of $(\beta/2)^r/r!$ for $r\ge0$ (zero for $r<0$) with its reflection, by expanding the exponential. Its adjacent ratios decrease. Indeed the two Toeplitz arrays have nonnegative ordered minors of size two by decreasing ratios and interval support. Cauchy–Binet on finite intermediate sets and passage to the limit give the same for their product. Hence $0<t_k\le t_1^k$. Writing $u=\cos\theta$, one has $t_1=(4\mathbb E u^2-1)/3$ and $1-t_1=4\mathbb E u/\beta$ by integrating the derivative of $(1-u^2)^{3/2}e^{\beta u}$. The tilted mean increases by the variance identity. At one it is at least $1/(4\cosh1)>1/8$ by $u\sinh u\ge u^2$ and the untilted second moment $1/4$. Thus $t_k^m\le e^{-mk/(2\beta)}$. For $m\ge14\beta$ use $e^7>512$ (already the sum through degree seven exceeds 512).

**CHECKED product weight.** $W_d$ interchanges $A_i,B_i$ exactly by the index definitions. Thus $W_e P_{ed} W_d$ passes both tests whenever $P_{ed}$ does. Move every swap to the right and use $W_d^2=I$. Apply the main estimate to each term with its own input pairing, then add using nonnegative pivots. For the example put $u=gh$. The first-leg actions cancel in $U_A(g)U_B(g^{-1})$. Schur orthogonality on the two remaining legs gives
$$
\int\bar V_d(g)\otimes\bar V_d(g)^{-1}\,dg
 =\mathrm{Swap}/d
$$
since the entry $(a,b;c,l)$ is $\delta_{al}\delta_{bc}/d$. Hence the joint average is $(W_d/d)\int w(u)U_B(u)\,du$. This uses the exact order of the rotations and a density depending only on the product.

This distinction matters even for a single Wilson plaquette with its other two links fixed at identity. For $d=2$ the swap in either basis has first row $(1/2,\sqrt3/2)$ and lower right entry $-1/2$ by orthogonality. In $B,B$ the average is this matrix times $\mathrm{diag}(1,t_1)/2$. In $A,A$ the order reverses. In both cases the lower right entry is $-t_1/4<0$ for every positive coupling. Direct entrywise positivity fails, while the swap argument gives the estimate without error from this sign.

**CHECKED arbitrary joint law with matched ends.** Compute the inner product of $U_A(g)^* A_i$ and $U_B(h) B_j$ before projection. For orthonormal spin matrices $T_\alpha$ at $i$ and $Q_\nu$ at $j$, put $M_\alpha=V_d(g)^*T_\alpha V_d(g)$ and $R_\nu=V_d(h)Q_\nu V_d(h)^*$. Expanding the four slots gives
$$
\frac{\sum_{\alpha,\nu}\operatorname{tr}(M_\alpha^*R_\nu T_\alpha Q_\nu^*)}{\sqrt{n_i n_j}}.
$$
Each of $\sum_{\alpha,\nu}\|M_\alpha^* R_\nu\|_{HS}^2$ and $\sum_{\alpha,\nu}\|T_\alpha Q_\nu^*\|_{HS}^2$ equals $n_i n_j/d$ by the two scalar matrix sums above. Cauchy–Schwarz bounds the entry by $\sqrt{n_i n_j}/d$. At zero both rotated matrices are $I/\sqrt d$, so equality holds there with positive sign pointwise. Average last. This proof also checks the recoupling bound directly at $g=h=1$.

**CHECKED test for more general rotation words.** For a probability law on four group elements $g_1,g_2,g_3,g_4$ acting on the four legs in their original order, keep the $A,B$ ends. In the last trace calculation take $M_\alpha=T_\alpha$, $R_\nu=V_d(g_1)Q_\nu V_d(g_4)^*$ and replace $Q_\nu^*$ at the right by $(V_d(g_2)Q_\nu V_d(g_3)^*)^*$. The two sums of squares are unchanged. Thus one only needs to test the loss at the pivot,
$$
 |K^{AB}_{ij}|\le \sqrt{n_i n_j}/d,\qquad
 G=\frac{1}{d^2}\mathbb E\,\chi_d(g_1g_4^{-1}g_3g_2^{-1}),
 \qquad \chi_d=\operatorname{tr} V_d.
$$
In particular the previous case has $(g_1,g_2,g_3,g_4)=(gh,g,1,h)$ and the product in the character is the identity. For an array of these equal-spin blocks with nonnegative masses $m_{ed}$ multiplying the probability averages, set $C_{ed}=m_{ed}/d$ and scale the pivots $G_{ed}$ by the same masses. The squared error is bounded by $(B^2-1)\|C\|_{HS}^2$ even if the pivots have signs. Assuming finite norms, $\|C\|_{HS}\le(25/24)\|G\|_{HS}$ still gives the $1/200$ target at $\eta=1/512$. This tests a weighted total rather than the worst character. It can fail badly for large spins.

## Limits

**CHECKED formal scope.** [TwoFrames.lean](../work/TwoFrames.lean) proves the finite weighted sum, the same-frame and mixed-frame implications from explicit scalar laws and coefficient hypotheses, the exact remainder for the first $n$ terms of the dimension series at $1/512^2$ after clearing denominators, and the numerical margins including $25/24$. [Pairing.lean](../work/Pairing.lean) proves the doublet coordinate checks in [loop-frame](loop-frame.md), up to relabelling and orientations. These files use Lean's kernel. The group actions, integrals, correlation extensions, infinite sums, singular-value estimates and transfer interpretation here are hand arguments.

**CHECKED failure with mismatched ends.** For $d=2$ take one product of the actual actions on pairs $12$ and $14$ in that order as matrix factors, with $g=i\sigma_x$ and $h=i\sigma_z$ (Pauli matrices), and average by simultaneous Haar conjugation of $g,h$. In frame $A$ the second factor carries $P_0$ to the rank-one projector onto $h/\sqrt2$. The first factor left-multiplies this projector by the conjugation action of $g$, which sends $h$ to $-h$. Pairing with $P_1/\sqrt3$ gives $-1/\sqrt3$ even after averaging, while the $A,A$ pivot is zero by tracelessness. Thus the envelope itself fails for these ends. This joint law is a counterexample to an abstract implication from gauge covariance and positivity of the measure. It is not a Wilson slab computation.

**CHECKED earlier three-pairing alternative, retained for comparison.** For four doublets write $x,y,z$ for the normalized singlet lines in the three pairings. Orient so that their vectors sum to zero and all distinct overlaps are $-1/2$ (the two-dimensional alternating tensor identity). Write $A_i(u)=P_i+u(I-P_i)$ on this plane with $P_i$ the line projector. For $0\le u\le1/64$,
$$8\operatorname{Tr}(A_x A_y A_z)=(1+u)(10u-1-u^2).$$
Indeed distinct pair and triple projector traces are $1/4$ and $-1/8$. The trace is at most $-3/64$, excluding a common entrywise nonnegative basis. Here $10\beta$ repeats suffice for $u\le1/64$ by the preceding estimate.

For a sum $\sum_w c_w K_w$ of words of length at least two in these three pairings, all factors with $0\le u\le1/64$, let $p,q$ be common first-applied and last-applied unit lines. Put $a_w=\langle q,K_wp\rangle$. If $W=\sum|c_w a_w|>0$ and $|\sum c_w a_w|\ge3W/4$, the earlier relative rank-one error bound $25/1728$ still applies. Here is the scalar check. Parallel and perpendicular magnitudes $(A,B)$ after a factor satisfy $16B\le A$ starting from $(1,0)$. After the next, $C\ge A/2-B\ge3A/8$ and $D\le(A+B)/64$, so $16D\le C$. The absolute determinant after the first factor is at most $A^2/64$ and each further step gives at most $C^2/576$. Apply the estimate forward and backward. In the endpoint bases both off-diagonals cost at most $|a_w|/16$, and the remaining corner costs at most $(1/576+1/256)|a_w|$. For the sum the ratios to the leading entry become $1/12$ and $13/1728$. Replacing the last corner by the off-diagonal product divided by the leading entry costs at most $13/1728+1/144=25/1728$ in relative Hilbert–Schmidt norm. Omitting the sign hypothesis here is unsafe. At zero $P_xP_yP_x+2P_xP_yP_zP_x=0$.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, open for the actual Wilson slab. At one common coupling and even side $D$, double the four directions successively. On each shape test $T^{D/2}$ for a fit by $H$ above up to left and right isometries, with residual at most $1/400$ of the true Hilbert–Schmidt norm. Require a rank-at-most-one fit to $G$ with relative error $\le1/100$. The combined relative cost is at most
$$1/400+(401/400)(1/200+1/100)<1/55.$$
The earlier three-pairing alternative works with $25/1728$ in place of the sum. Retaining the largest squared singular value yields purity at least $(1-1/55^2)^2$. The four log costs weighted $8,4,2,1$ then sum to at most $30/3024<1/100$ by $-\log(1-x)\le x/(1-x)$. This is a sufficient diagnostic, with no verified fit.

- **Two-label test (2026-12-28)** · CHECKED, failed without further label weights. Take one copy each of $d=1,2$ with no mixing and equal external weights. In each use the joint average of $U_A(g)U_B(h)$ with output $A$ and input $B$. The pivot computation gives $G=\operatorname{diag}(1,1/2)$ for every probability law, including the single plaquette above, independent of the end filters. The best relative rank-one error is $(1/2)/\sqrt{1+1/4}=1/\sqrt5$. Even exact projection onto intermediate singlets leaves this error. With another relative weight $0\le w\le1$ on the doublet, the $1/100$ test forces $w\le 2/\sqrt{9999}$. The actual transfer may mix or reweight labels. This example rules out deriving the rank-one fit solely from this pair geometry.
- **First rejections (2026-12-28)** · CHECKED. The raw-link exclusion in LIBRARY link-band.md rules out fitting the weak family with only a fixed low band on one bare boundary link. The present estimate permits growing spin labels. For a proposed strip compute its pivot and the first off-diagonal. A zero pivot with nonzero off-diagonal kills the relative entry bound. A negative coefficient by itself only rejects direct entrywise positivity. With ordered mixed ends try the character test before discarding the strip.
- **Abelian control (2026-12-28)** · CHECKED. A fixed U(1) character has just one channel and yields no nontrivial comparison of pairings. Direct sums can leave many unsuppressed zero channels. The abstract error arithmetic alone has no nonabelian force.
