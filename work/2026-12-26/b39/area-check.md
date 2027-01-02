# Arithmetic scope for the Hessian flux

**PROVED in [paper 20, §§2–3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.pdf).** The positive square test is combined with a divergence. [The card](../../../tools/hessian-flux.md) states the reduction, hypotheses and ansatz. No code from the source was run.

**CHECKED in the Lean kernel.** Lean 4.33.1, one thread, 530 MB Lean memory setting per module. The declarations Area.checkedB and Area.checkedA in [NetBase.lean](../../../work/2026-12-26/b39/NetBase.lean) and Area.checkedD in [NetProof.lean](../../../work/2026-12-26/b39/NetProof.lean) assert that the specified Boolean test on the three literal natural numbers returns true. Each reports only propext. See NetProof.log. The determinant proof combines smaller declarations in NetPart0.lean through NetPart5.lean using Area.combine. Each terminal proof uses decide +kernel. No native decision procedure is trusted. The initial full expression and a first partition accumulated too much memory in a single Lean invocation. See attempt.log and attempt2.log. The generated NetCheck.lean is an intermediate for partition.py, unsuitable as a single compilation under the limit.

**CHECKED by hand, outside the kernel.** Rows index t and columns v, degrees (3,2), (5,6), (12,13) in order B,A,D. Each text net starts with a common positive denominator followed by numerator rows. Digit number i(n+1)+j from the low end, with 304 bits per digit, represents the numerator multiplied by 2^200 plus 2^288. All initial numerators have magnitude below 2^87. Even the largest sum of two digits fits, and no average leaves this range. Each recursive level halves at most 12+13 times along any dependency chain. At depth eight the reserve of 200 binary factors suffices. Thus adding a shifted copy and dividing by two performs exact lane-by-lane averages. At the edge of a row any extraneous neighbour can only reach entries already outside the shrinking valid segment. The first and last masks extract the two boundaries of the de Casteljau triangle. The recursive left output shifts one position and the right boundary retreats one position. These are precisely the two half-interval nets by repeated affine interpolation.

A one in the bias position of each digit gives nonnegative coefficients. The two strict comparisons are the corners of the lower edge. For local v below one, the basis term at one of these corners is positive even when t is an endpoint. Each point of the original square with v below one lies in a terminal square with that local property, choosing the upper neighbour at an internal horizontal boundary. This proves the needed strict signs given the net identification. The test does not assert the sharper numerical minimum of B.

**CHECKED conversion by a separate diagnostic.** [area.py](../../../work/2026-12-26/b39/area.py) builds integer nets by symbolic differentiation, a rank-one determinant update and homogenization. For unpenalized coefficients a,b,c of the quadratic, the scaled determinant before the final factor is
$$8B(ac-b^2/4)-w^2(a g_0^2-b g_0 g_1+c g_1^2).$$
The squared penalty cancels. [auditnet.py](../../../work/2026-12-26/b39/auditnet.py) independently propagates two first derivatives in the original variables u,r and evaluates the unsimplified minors at a 13 by 14 grid of interior rational arguments. It decodes the actual Lean numerals and compares Bernstein evaluation there. See area.log and auditnet.log. This catches mismatches but does not formally identify the geometric expressions with the nets. The hand reduction, source transcription, polynomial conversion, bit-packing argument, integration at singularities and global geometry are outside the Lean declarations.

For reproduction from this task folder use Python in isolated mode for each named script in order, then the serial Lean driver. The subdivision planning script only chooses the sizes of proof modules. The assembly theorem still requires all four children at every split.

```sh
python3 -I work/area.py
python3 -I work/quadrants.py
python3 -I work/makenet.py B A D
python3 -I work/partition.py
python3 -I work/auditnet.py
sh work/check.sh
```
