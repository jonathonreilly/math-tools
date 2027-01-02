import Init

/- Integer certificates for the calculus proof of scalarS54.
   All cube comparisons below have nonnegative sides. -/
namespace Polarization
-- f''(16/25) > -1/4. Enclose (9/5)^(2/3) above by 3/2
-- and (1/5)^(2/3) below by 17/50.
theorem small :
    9^2*2^3 < 5^2*3^3 ∧ 17^3*5^2 < 50^3 ∧
    4*2*125*(7*75) < 3*64*15*50+4*2*125*(23*17) := by decide +kernel

-- 3-8u^2/9-u stays positive up through u = 4/3.
theorem third : 3*81 > 8*16+4*27 := by decide +kernel

-- On [4/3,3/2], multiply the lower bound
-- (2/3)*(8/27)*(-2/9+(17/9)*(12/25)) > 1/8.
theorem middle :
    5^2 < 8*2^2 ∧ 12^3*3^2 < 25^3 ∧
    8*2*8*17*12 > 3*27*9*25 + 8*2*8*2*25 := by decide +kernel

-- On [3/2,sqrt 3], (2/3)*(4/7)^3*2*(3/5) > 1/8.
theorem large : 3*4^2 < 7^2 ∧ 3^3*2^2 < 5^3 ∧
    8*2*4^3*2*3 > 3*7^3*5 := by decide +kernel

-- sqrt 3 < 17321/10000. Compare eighth powers against cubes.
theorem endpoint :
    3*10000^2 < 17321^2 ∧
    27321^8*100^3 < 1459^3*10000^8 ∧
    7321^8*1000^3 < 436^3*10000^8 ∧
    6349^3 < 2^8*1000^3 ∧
    14590+436+4000 < 3*6349 := by decide +kernel
#print axioms small
#print axioms third
#print axioms middle
#print axioms large
#print axioms endpoint
end Polarization
