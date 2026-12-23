from pathlib import Path
import re
from fractions import Fraction as Q
w=Path('work')
stage=['import Std','namespace Witnesses','',
       '-- X/d^2 and Y/d^3 are substituted after clearing d^6.',
       'def good (a b c e f X Y d : Int) : Prop :=',
       '  Y^2 + a*X*Y*d + c*Y*d^3 = X^3 + b*X^2*d^2 + e*X*d^4 + f*d^6','']
for n in [30,31]:
    data=(w/f'r{n}'/'txt').read_text()
    coeff=re.findall(r'(?m)^a-invariants\[([-0-9, ]+)\]$',data)
    assert len(coeff)==1
    abcef=tuple(map(int,coeff[0].split(',')))
    assert len(abcef)==5
    pairs=re.findall(r'(?m)^\((-?[0-9]+(?:/[0-9]+)?), (-?[0-9]+(?:/[0-9]+)?)\)$',data)
    assert len(set(pairs))==len(pairs)==n
    args=' '.join(f'({v})' for v in abcef)
    stage.append(f'def on{n} := good {args}')
    for i,pair in enumerate(pairs,1):
        x,y=map(Q,pair)
        d=y.denominator//x.denominator
        assert d>0 and d**2==x.denominator and d**3==y.denominator
        name=f'w{n}_{i}'
        stage.append(f'theorem {name} : on{n} ({x.numerator}) ({y.numerator}) {d} := by')
        stage.append(f'  unfold on{n} good')
        stage.append('  decide +kernel')
        stage.append(f'#print axioms {name}')
    print(n,len(pairs),'distinct coordinate pairs with checked denominators')
stage.append('end Witnesses')
(w/'Witnesses.lean').write_text('\n'.join(stage)+'\n')
