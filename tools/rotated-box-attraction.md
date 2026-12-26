---
name: A radial attraction dominated by averages of box counts
does: Uses smoothed autocorrelations of rotated cubes to compare pressure to a density transform with an error proportional to the first range moment divided by the new range.
use_when: The attraction kernel can be designed and a small pressure error must remain small after division by the next mass.
kind: comparison
field: Continuum statistical mechanics
status: conditional
checked: Codex checked both energy inequalities, the direction of the partition comparison, boundary terms and scale constraints by hand. Analytic inputs remain conditional.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-radial-continuum-phase-transition-with-algebraic-decay-September-24-2026/paper.pdf §§2–5 and 7 for the reference estimates and iteration. This choice of kernel and comparison are derived here.
found: 2026-12-22
---

## Statement

**ARGUED · proposed strengthening of row 10.** The paper does not state this comparison. In three dimensions let $c$ be the uniform probability density of a centered cube of side $1/4$, $\eta$ a smooth nonnegative radial probability density supported in the ball of radius $1/4$, $f_U=(c\circ U^{-1})*\eta$ and
\[
 w=\int_{SO(3)} f_U*\widetilde f_U\,dU,\qquad
 \widetilde f(x)=f(-x),\qquad w_R(x)=R^{-3}w(x/R),
\]
with Haar probability. This gives a smooth radial nonnegative unit-mass kernel of support radius at most $\sqrt3/4+1/2<1$.

Use a bounded nonnegative radial core $\psi$ of range at most two, fixed $t>0$, $\varphi_0=\psi-t\sum_j\alpha_j w_{R_j}$, $R_j\ge1$, $\alpha_j\ge0$, $a>0$, $\sum_j\alpha_j+a\le A_*$ fixed, $M=1+\sum_j\alpha_jR_j<\infty$. Write $Q_\varphi$ for the free-cube infinite-volume limit of $(tV)^{-1}\log\Xi_\varphi$ with Lebesgue positions, weight $\exp(thN-\beta\sum_{i<j}\varphi(x_i-x_j))/N!$. Work on a compact set of $(\beta,h)$ with $\beta>0$. Assume these uniform inputs.

1. The two pressure limits exist. The full physical gas with interaction $\varphi_0-ta w_R$ has uniformly bounded second moments for counts of cells of side $1/4$, including cropped cells. The reference has the same bounds also at the shifts below.
2. $T_aQ(\beta,h)=\sup_u\{Q(\beta,h+\beta au)-\beta au^2/2\}$ for $Q=Q_{\varphi_0}$ is attained with $|u|\le U_*$. In a large reference cube of volume $V$, after multiplying each count term by $\exp(\beta ta N^2/(2V))$, the sum above $D_*V$ is at most one. Use the moment bounds up to shifts $h+\beta av$, $|v|\le\max(U_*,D_*)$.

Then for all sufficiently large $R$, uniformly in the ranges and masses,
\[
 -C a R^{-3}\ \le\ Q_{\varphi_0-ta w_R}-T_aQ_{\varphi_0}
 \ \le\ C\left(M/R+\log(2R)/R^3\right).
\]
**PROVED** in row 10 §§2–5 are the inputs for the bounded core and constants of [the range comparison](range-weighted-kac.md), with $A_*=A+1$. Fix this $w$ before choosing $t$. The manuscript's own two-sided error uses a different estimate.

## Why it works

**CHECKED · energy comparison.** In a cube of side $L$ put $\mu=\sum_i\delta_{x_i}$, $W=\sum_{i<j}w_R(x_i-x_j)$, $s=R/4$, $V=s^3$. Subscript $R$ on a density means dilation preserving its integral. Then
\[
 \frac{N^2}{(L+R)^3}\le 2W+Nw_R(0)=
 E_U\|\mu*f_{U,R}\|_2^2
 \le E_{U,z}\sum_B N_B^2/V .
\]
The first inequality is Cauchy–Schwarz on the enlarged cube. Smoothing contracts $L^2$. Squaring the unsmoothed moving count and integrating over the center is precisely averaging a grid of side $s$ over its origin $z$ in one cell, at rotation $U$. Each grid covers all space.

**CHECKED · lower pressure.** At a maximizing $u$, completing the square gives
$W-uN\ge-(L+R)^3(u+w_R(0)/2)^2/2$ for every configuration. Compare directly to the full reference gas shifted by $\beta au$. Send $L$ to infinity first. Bounded $u$ and $w_R(0)=O(R^{-3})$ give the lower bound.

**CHECKED · upper pressure.** For each grid let $A_g$ be the log weight retaining only within-box reference bonds and replacing $\beta taW$ by $\beta ta\sum_B N_B^2/(2V)$. Let $A$ be the true log weight relative to the same factorial measure and $\nu$ the true Gibbs probability. Jensen gives
\[
 \log\Xi\le E_g\log\Xi_g+ E_\nu E_g(A-A_g).
\]
This direction matters. It only requires moments under the physical gas. In the last expectation the new attraction costs at most zero, as do removed repulsive bonds. Two points at distance $r$ land in different boxes with probability at most $\min(1,\sqrt3 r/s)$ by a union bound over the three coordinates. For the old term at $R_j$ the sum of cellwise suprema in one row is $O(\alpha_j)$ since its height is $O(\alpha_jR_j^{-3})$. Multiply by $O(R_j/s)$, bound pair counts by the uniform second moment and sum rows. The result divided by $tL^3$ is $O(M/s)$.

The grid partition function factors. Enlarge cropped boxes to full boxes by positivity. Rotation does not change their integrals. Their number times $V/L^3$ tends uniformly to one as $L\to\infty$ for fixed $s$. For $N\le D_*V$ the reweighted term is at most the reference grand sum at shift $v=N/V$ times $\exp(-\beta ta V v^2/2)$. The tail costs at most one. At each shift the reference box pressure is at most $Q_{\varphi_0}+C/s$. To see this, tile a large cube by independent reference boxes and use Jensen for the cross interactions in the full reference. Drop all attractive cross rewards. Only cells within a fixed distance of a face contribute to the remaining core cost, $O(s^2)$ per box by the reference moments. This argument works without grid alignment. Counting the remaining terms gives the logarithmic error.

## Limits

**ARGUED · schedule.** For any $0<\sigma<1/2$, choose $1<q<(1-\sigma)/\sigma$ and $b=q/(1-\sigma)$. Set $a_1=A$, $R_2=R_1^b$, then $a_n=R_n^{-\sigma}$ and $R_{n+1}=R_n^q$ for $n\ge2$. The first error is $O(R_1^{-1})$. At later steps the previous first moment is $O(R_n^{(1-\sigma)/q})$ by a geometric bound, including $A R_1$ by the choice of $b$. Thus the error divided by $a_{n+1}$ decays with exponent $1-(1-\sigma)/q-q\sigma=(q-1)(1-(q+1)\sigma)/q>0$. The initial exponent is $1-b\sigma>0$. These are the losses needed by [the support iteration](active-slope-bands.md). Compact support and geometric spacing bound the sum at radius $r$ by $O(r^{-3-\sigma})$ beyond the first range. The endpoint $1/2$ fails this budget. See [coverage.md](../coverage/openai.md) for scope. I have not independently verified the entire thermodynamic or support construction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · failed for direct use.** This designs an attraction. The Wilson action is fixed, and even the improved pressure bound would be multiplied by the fine volume. A positive box representation would need to preserve the action and cancel all seam costs first.
- **ARGUED · Single-species continuum phase transition (2026-12-22) · open for finite range.** The comparison allows faster tails conditional on row 10's inputs. It still uses infinitely many scales. Truncating the potential can smooth the pressure corner.
