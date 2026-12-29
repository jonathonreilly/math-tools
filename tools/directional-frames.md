---
name: Paying for tensor powers by changes of binary frame
does: Convert a labelled scalar network into an exponent saving when the total dimension changed is below the ordinary axis count.
use_when: One can route arbitrary live arrays through gates with common subspaces and a small total decrease in dimension.
kind: multiscale
field: Tensor computations
status: proved
checked: CHECKED by Codex by the indicator cancellation, terminal phases, dimension balance and a smaller instance. Lean checks its integer budget. No network was run.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-power-saving-for-the-exact-discrete-Fourier-transform-September-25-2026/main.pdf §2, scalar network through exact batching. The authors credit the underlying network to their cited motif construction.
found: 2026-12-26
---

## Statement

PROVED · Put \(a=(1+i)/2,\ b=(1-i)/2,\ C=\left(\begin{smallmatrix}a&b\\b&a\end{smallmatrix}\right)\). A fixed complex scalar network on \(W\) live wires must act as a signed permutation on **all** of them. Label each terminal and gate by a nondegenerate subspace of the dot product space \(\mathbb F_2^m\), \(m\ge2\). Each edge joins nested spaces whose orthogonal difference admits an orthonormal basis. With \(P_U\) the binary orthogonal projection, assume for each routed input label \(U\) and output label \(V\),
\[
 \mathrm{wt}(P_Vx)-\mathrm{wt}(P_Ux)\equiv \mathrm{wt}(x)+2[z\cdot x]\pmod4
\]
for some fixed translation \(z\) on that route. Let \(s\) sum the absolute dimension changes on physical edges, \(W_*\ge W\) a fixed power of two. If \(1<\lambda=m-(Wm-s)/W_*<m\), then \(C^{\otimes k}\) costs \(O(2^k(k+1)^{\log_m\lambda})\) exact operations including addresses. This is the criterion extracted from the paper's concrete proof.

## Why it works

PROVED · In Walsh coordinates attach phase \(i^{\mathrm{wt}(P_Ux)}\) to each array. A pointwise scalar gate commutes with the common frame. Only edge changes survive. Orthogonal binary vectors have additive weights modulo four. Each residual unit vector \(v\) thus costs one \(aI+bR_v\) or its inverse, \(R_v\) translation by \(v\). Squaring gives \(R_v\), so inversion needs only a translation. The route hypothesis supplies the target up to a final permutation.

Use \(f=\lfloor k/m\rfloor\) parallel columns of \(m\) bits, doing the remainder directly. An invertible binary basis change in each column turns each directional step into \(2^{k-f}\) fibers of \(C^{\otimes f}\). Pack by prefix traversal with a fixed table for column digits. Add \(W_*-W\) ordinary roles. For large \(k\), the number of fibers is divisible by \(W_*\). Full batches yield normalized cost \(t(k)\le O(1)+\lambda t(f)\). One initial partially used batch costs a fixed factor.

**Witness recipe.** Take triples of an \(h\)-set, \(v=\binom h3,\ m=h^3\). Two banks indexed by three triples each carry \(v^3\) entries. In each of three stages vary one triple at a time. Use \(X\to Y\) addition, \(Y\to X\) subtraction, then \(X\to Y\) addition to give \((-Y,X)\). Each invocation has \(h+1\) centers and one side for each ordered pair \(S,T\) of even intersection. Define \(Gx\) by point sums and a total, \(Rc\) by half the sum at the three points minus half the total. Let \((Vx)_{ST}=x_T\) and \(JA\) sum side values at \(S\) weighted by \((1-|S\cap T|)/2\). CHECKED · \(RG+JV=I\) by the four intersection sizes. Subtract \(JA,Rc\) from target in order, add \(Vx,Gx\) to sides and centers, add \(Rc,JA\) to target, undo the center and side additions. Reverse the word with signs reversed for stage two, interchanging logical source and target.

Here are the labels needed to reproduce the saving. Put \(D=\mathbb F_2^h\), \(E=D^{\otimes(j-1)}\) at stage \(j\), \(P\) the line of the previous triple indicators tensored together, \(B=P^\perp\) in \(E\). Tensor every gate label below with the future indicators' line. Empty products give a full one-dimensional space. With \(t\) the current bank indicator, give the eight chronological gates the labels
\[
 B\otimes\langle t\rangle,\ B\otimes D,\
 (B\otimes D)\perp(P\otimes\langle t\rangle),\ E\otimes D,\
 B\otimes D,\ (B\otimes D)\perp(P\otimes t^\perp),\
 E\otimes D,\ E\otimes D.
\]
Group side gates by their bank entry and center gates over the whole invocation. Use the same physical labels in stage two. Terminals are zero to full except the \(X\to Y\) routes, where the triple tensor line goes to its perpendicular. Its generator \(u\) has odd weight 27, so subtracting twice the line weight gives the terminal correction \(2[u\cdot x]\).

## Limits

CHECKED · Neighbor indicators are orthogonal, giving the side-wire inclusion between the third and sixth gates. Bank labels expand and align across stages by splitting \(E=B\perp P\). Nonzero residual factors are full spaces, unit lines or complements with a coordinate outside the indicated supports for \(h>6\). Include the terminal changes on side and center wires. A nondegenerate binary space with a unit vector has an orthonormal basis, since an alternating plane \(p,q\) can be absorbed with a unit \(w\) by taking \(w+p,w+q,w+p+q\). Nondegeneracy alone would fail for alternating spaces.

Only centers decrease, once by \(h\) each. With \(d=\binom{h-3}3+3(h-3)\),
\[
 W=2v^3+3v^2(vd+h+1),\qquad Wm-s=2v^2(v-3h(h+1)).
\]
The manuscript uses \(h=100,\ W_*=2^{71}\). Substitution of \(h=24\) in the same construction gives \(W=34666942577344,\ W_*=2^{45},\ Wm-s=1835266048\). Replay.budget checks these counts and \((Wm-s)/(mW_*)>3\cdot10^{-9}\). As \(\log(24^3)<10\), the hand argument gives \(\log_m\lambda<1-3\cdot10^{-10}\). No practical crossover or optimality claim.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. This reduces arithmetic work while leaving every eigenvalue of the target transform as prescribed. It supplies no contraction.
- Exact tensor complexity (2026-12-26) · CHECKED, smaller parameters above work in the dimension test. For another incidence family first check the orthogonality of all uncanceled sides and whether the decreases consume the terminal saving.
