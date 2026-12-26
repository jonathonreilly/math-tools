---
name: Separating graded generator counts by torsion profiles
does: Choose two prime multiplicities so that one product hides their crossover and another preserves it.
use_when: A lower bound maximizes over primes separately in each degree and a competing invariant pools degrees.
kind: counterexample
field: Integral homology and Hamiltonian dynamics
status: proved
checked: CHECKED by Codex using positive parts and the dimension-nine specialization. Smale and global handle theory not reverified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Hamiltonian-Fixed-Points-Below-the-Stable-Morse-Number-October-5-2026/paper.pdf §§3–6, degreewise loss formula | https://github.com/openai/math/blob/25d68c071b/preprints/Sharpness-of-the-Cyclic-Integral-Floer-Bound-Below-the-Stable-Morse-Number-October-5-2026/sharp-cyclic-integral-floer-bound-below-stable-morse-number.pdf §§2–5, especially §5.1–3 | https://github.com/openai/math/blob/25d68c071b/preprints/Hamiltonian-Fixed-Points-Below-the-Stable-Morse-Number-in-Dimension-Twenty-Two-October-5-2026/hamiltonian-fixed-points-below-stable-morse-number.pdf §§3–5, simultaneous projection and counts
found: 2026-12-22
---

## Statement

**PROVED** Write $b$ for total free rank and $\lambda=b+2\sum_j d(\mathrm{Tor}\,H_j)$, where $d$ is the minimum number of generators. Let $X$ have finitely generated integral homology, zero in high degrees. In each of the two degree lists $1+2j,2+2j$ suppose the torsion is $(\mathbb Z/2)^{a_j}\oplus(\mathbb Z/3)^{q_j}$ with the same finite sequences in both lists, zero elsewhere. Take a factor with free even homology of ranks $e_k$ in degree $2k$. Write $E=\sum e_k$, $Q=\sum q_j$, $\delta=a-q$. Then
\[
 \lambda(X\times B)=E b(X)+4EQ+4\sum_j ((e*\delta)_j)_+.
\]
If $\sum a_j\le Q$, pooling degrees by parity before taking generator counts removes exactly the last term.

Take $C=X\times\mathbb{CP}^1$ and $M=X\times Y$, with $Y$ the blow-up of $\mathbb{CP}^1\times\mathbb{CP}^1$ at its four coordinate corners. The respective kernels are $(1,1)$ and $(1,6,1)$. For $\delta=-1$ on $1,\ldots,L$ except $+1$ at $2,L-1$, zero elsewhere, $L\ge6$, one gets $\lambda(M)-4\lambda(C)=32$ and $4\lambda(C)$ equals the parity-pooled count of $M$.

## Why it works

**CHECKED** Künneth convolves each prime separately. Coprime cyclic factors pair off, so $d=\max(a,q)=q+(a-q)_+$. The two-term kernel leaves no positive entry. The three-term kernel leaves $-1+6-1=4$ at $3,L$ only. Multiplying the profiles by $m$ multiplies the gap by $m$. In the dimension-22 paper the different choice $a=m(2,2,2,2,2,2)$ and $q=m(1,3,4,4,3,1)$ gives excesses $2m$ and $12m$ per list, hence gap $16m$.

**PROVED** To realize the profiles, take $S_p$ the quotient of a square elliptic curve times an elliptic curve with lattice $\mathbb Z+i\mathbb Z$ for $p=2$ or $\mathbb Z+\zeta_3\mathbb Z$ for $p=3$. Divide by translation by $1/p$ on the first factor combined with multiplication by $\zeta_p=e^{2\pi i/p}$ on the second. The latter lattice modulo $\zeta_p-1$ gives respectively two binary generators and one ternary generator in $H_1$, repeated by duality in $H_2$. Each surface has total free rank eight. Blowing up a smooth center of complex codimension $c\ge2$ adds its homology shifted by $2,4,\ldots,2(c-1)$.

**ARGUED · Combining companions.** In $\mathbb{CP}^9$ put $m$ copies of the seven-center package
\[
 2(S_2\times\mathbb{CP}^1),\quad 3S_3,\quad 2(S_3\times\mathbb{CP}^2).
\]
Start in disjoint linear spaces and project repeatedly, avoiding all pairwise secants (dimension at most nine) and tangent spaces (at most eight). This uses the dimension-22 paper's lemma on the sharpness paper's centers. Blow up the disjoint union. **CHECKED** For $m=1$ the shift counts $f_r(j)=\#\{k+l=j:1\le k\le6-r,\ 0\le l\le r\}$ give
$a=4f_1=(4,8,8,8,8,4)$ and $q=3f_0+2f_2=(5,7,9,9,7,5)$. Thus $Q=42$, $b(X)=10+496m$ for $m$ packages, and the two counts become $80+5312m$ and $80+5344m$ (smaller first). This predicts cyclic sharpness already in real dimension 22. The printed sharpness example uses real dimension 3332.

## Limits

**CITED** For simply connected closed smooth manifolds here of dimension at least nine, the geometric Morse input identifies the ordinary and stable counts with $\lambda$. For the geometric application use the simple connectivity of the blow-ups, the product Kähler form with circle-invariant form on $Y$, and the [involution perturbation](finite-order-perturbation.md). The half-turn fixes four exceptional lines. Their normal degree $-1$ gives Chern number one, so the cyclic grading is parity. I checked the profile arithmetic, not the full differential topology or the external Bai–Xu bound. Torsion in the second factor would introduce additional terms.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. Transfer multiplicity adds over sectors. Testing two one-dimensional sectors already separates that sum from a generator maximum.
- **ARGUED · Sharp integral Arnold bounds (2026-12-22), open for the combined example.** The two papers suggest saturating the cyclic estimate with unbounded deficit in fixed dimension. Reject if either product acquires extra torsion or the four fixed components cease to be disjoint.
