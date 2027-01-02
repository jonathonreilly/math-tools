# Three offers · scope of the finite check

**CHECKED** for [row 24, §§4–5](https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/three-offers/paper/Three-Offer-Prophet-Inequality-EN-HJ-Yeo.pdf#page=4). The source of this check is the printed seven substitutions and (7), transcribed into [Offers.lean](Offers.lean). Lean 4.37.1, single worker, 750 MB Lean cap, kernel reduction via `decide +kernel`. Output. No downloaded proof code. The declarations use propext and Classical.choice.

## Meaning of the Boolean

**CHECKED by hand.** In a homogeneous polynomial of degree $e\le12$ in $a,b,c,d$, encode the monomial $a^{e-i-j-k} b^i c^j d^k$ at position $i+13j+169k$ in radix $B=2^{64}$. Positions are unique by base 13 and strictly below $13^3$. Evaluating at $(1,B,B^{13},B^{169})$ gives this signed encoding by the distributive law. Only homogeneous expressions of equal degree are added. In particular products of sextics give degree twelve without exponent collisions beyond ordinary collection of like terms.

A guard integer has digit $2^{63}$ at every position. For coefficients $|c_i|<2^{63}$, adding the signed encoding leaves each digit in $[0,B)$ without borrow. The high bit is set exactly for $c_i\ge0$. This is `good`. Shift these flags down by 63, subtract from the string of ones, and multiply by $B-1$. This gives a mask selecting all bits just at negative positions. Apply it to the guard minus the input, and clear high bits to get the encoding of $\max(0,-c_i)$ at every digit. The negative control includes separated positive and negative digits, where a test of the whole integer's sign would fail.

**CHECKED by hand.** Bound coefficient 1-norms by triangle inequality. In all rows $R,q',w',U$ have norms at most 4, $Q,W\le8$, $L\le12$. At the single and paired unit vectors for $(X,J,K_0)$ we have $T,Y\le2$, $X,J\le1$. In (7) this gives $\|D_*\|_1\le8(4+8)+4(16+8)=192$ and $\|P\|_1\le(16+32+16)2+4\cdot8\cdot2+32(1+12)=608$. Consequently
$$
 \|N\|_1\le[12\cdot8\cdot608+64(64\cdot3+160)]192+64\cdot64\cdot12\cdot12<2^{25}.
$$
Quadratic coefficient extraction subtracts at most two other evaluations. Each sextic and its negative part has norm below $2^{27}$. All three degree-twelve tests have norm below $6\cdot2^{54}<2^{63}$. This justifies every guard operation.

## What follows

**CHECKED.** The kernel verifies the packed signs and controls only. Homogeneity, decoding, transcription, reduction to the seven cones and the implication for real offers are outside the kernel. For the last algebra step write the quadratic as $A X^2+B_1 XJ+CJ^2+D_1 XK+EK^2+FJK$. Let $b,d$ be the coefficientwise negative parts of $B_1,D_1$. Nonnegative inputs imply $B_1\ge-b,D_1\ge-d$. The tests give $A,C,E,F\ge0$, $4AC\ge b^2$, $4AE\ge d^2$, $4AF\ge2bd$. For $A>0$, multiply the quadratic by $4A$ and bound below by $(2AX-bJ-dK)^2$. For $A=0$ both negative parts vanish at this input and each term is nonnegative.
