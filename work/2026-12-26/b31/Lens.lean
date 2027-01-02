import Init
/- Integers only. All input coordinates in units of 10^(-8).
   Function values are Taylor sums through degree 24 in units of 10^(-20).
   The analytic error argument is separate in the accompanying note. -/
def sc : Nat := 10^20
def co : Nat := 10^8
def arg : Nat := 1000*co

def rem0 (x : Nat) : Nat :=
  sc*x^0/(arg^0*1) +
  sc*x^4/(arg^4*24) +
  sc*x^8/(arg^8*40320) +
  sc*x^12/(arg^12*479001600) +
  sc*x^16/(arg^16*20922789888000) +
  sc*x^20/(arg^20*2432902008176640000) +
  sc*x^24/(arg^24*620448401733239439360000)

def rem1 (x : Nat) : Nat :=
  sc*x^1/(arg^1*1) +
  sc*x^5/(arg^5*120) +
  sc*x^9/(arg^9*362880) +
  sc*x^13/(arg^13*6227020800) +
  sc*x^17/(arg^17*355687428096000) +
  sc*x^21/(arg^21*51090942171709440000)

def rem2 (x : Nat) : Nat :=
  sc*x^2/(arg^2*2) +
  sc*x^6/(arg^6*720) +
  sc*x^10/(arg^10*3628800) +
  sc*x^14/(arg^14*87178291200) +
  sc*x^18/(arg^18*6402373705728000) +
  sc*x^22/(arg^22*1124000727777607680000)

def rem3 (x : Nat) : Nat :=
  sc*x^3/(arg^3*6) +
  sc*x^7/(arg^7*5040) +
  sc*x^11/(arg^11*39916800) +
  sc*x^15/(arg^15*1307674368000) +
  sc*x^19/(arg^19*121645100408832000) +
  sc*x^23/(arg^23*25852016738884976640000)

def atPoint (x t : Nat) : Nat × Nat × Nat × Nat :=
  let c := rem0 (1132*x) - rem2 (1132*x)
  let s := rem1 (1132*x) - rem3 (1132*x)
  let z := 868*t+927*co
  let h := rem0 z + rem2 z
  let u := rem1 z + rem3 z
  (x*c*u,t*s*h,x*s*h+t*c*u,2028*(co/1000)*sc*sc)

def margin : Nat := co*sc*sc/10^11

def bracket (t x : Nat) (pos : Bool) : Bool :=
  let (a,b,r,d) := atPoint (x-1) t
  let (f,g,v,_) := atPoint (x+2) t
  b+margin < a && f+margin < g &&
    if pos then d+margin < r && d+margin < v
           else r+margin < d && v+margin < d

def axis (y z : Nat) (pos : Bool) : Bool :=
  let s := rem1 z + rem3 z
  let d := 2028*(co/1000)*sc
  if pos then d+10^17 < y*s else y*s+10^17 < d

theorem offAxisTable :
    [bracket 4300000 134994255 false, bracket 9000000 130827246 true,
     bracket 22000000 118839391 false, bracket 50000000 87929007 true,
     bracket 81000000 15196497 false] = [true,true,true,true,true] := by
  decide +kernel

theorem axisTable :
    [axis 85000000 (927*co+868*85000000) true, axis 80000000 (927*co+868*80000000) false,
     axis (2*co) (868*(2*co)-927*co) false, axis 210000000 (868*210000000-927*co) true]
     = [true,true,true,true] := by
  decide +kernel

#print axioms offAxisTable
#print axioms axisTable
