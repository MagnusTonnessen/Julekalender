⎕IO←1

∇ numbers←ParseLine line;digits;mask
 digits←'0123456789'
 ⎕ES (∨/~line∊digits,'-,')/'Invalid wire instructions'
 mask←line∊digits
 numbers←{10⊥¯1+digits⍳⍵}¨mask⊂line
 ⎕ES (2>≢numbers)/'Expected a light and its neighbors'
∇

∇ distances←neighbors Distances start;frontier;steps
 distances←(⍴neighbors)⍴¯1
 frontier←,start
 steps←0
next:
 distances[frontier]←steps
 frontier←∪∊neighbors[frontier]
 frontier←(¯1=distances[frontier])/frontier
 steps←steps+1
 →(0<≢frontier)/next
∇

∇ grid←BuildGrid lines;wires;starts;ends;ids;first;second;neighbors;corners;across;north;edge;cornerDistances;side
 wires←ParseLine¨lines
 starts←∊{(¯1+≢⍵)⍴↑⍵}¨wires
 ends←∊1↓¨wires
 ids←∪starts,ends
 side←⌊0.5*⍨≢ids
 ⎕ES (((side×side)≠≢ids)∨0=2|side)/'Expected an odd square grid'
 first←ids⍳starts,ends
 second←ids⍳ends,starts
 neighbors←{∪(first=⍵)/second}¨⍳≢ids
 corners←(2=≢¨neighbors)/⍳≢ids
 ⎕ES (4≠≢corners)/'Expected four corners'
 cornerDistances←neighbors Distances ↑corners
 edge←side-1
 ⎕ES (∨/cornerDistances=¯1)/'Disconnected grid'
 across←(edge=cornerDistances[corners])/corners
 ⎕ES (2≠≢across)/'Expected two adjacent corners'
 north←neighbors Distances 1⊃across
 grid←(⊂ids),⊂0.5×edge+cornerDistances-north
 north←neighbors Distances 2⊃across
 grid←grid,⊂0.5×edge+cornerDistances-north
∇

∇ id←Middle grid;xs;ys;middle
 xs←2⊃grid
 ys←3⊃grid
 middle←0.5×⌈/xs
 id←↑((xs=middle)∧ys=middle)/↑grid
∇

∇ position←references Locate grid;ids;indices;points;origin;localBasis;referencePoints;referenceBasis;relative
 ids←↑grid
 indices←ids⍳↑references
 ⎕ES (∨/indices>≢ids)/'Unknown light ID'
 points←⍉2 4⍴∊{⍵[indices]}¨1↓grid
 origin←points[1;]
 localBasis←points[2 3;]-2 2⍴origin
 referencePoints←2⊃references
 referenceBasis←referencePoints[2 3;]-2 2⍴referencePoints[1;]
 relative←(points[4;]-origin)⌹⍉localBasis
 position←⌊0.5+referencePoints[1;]+relative+.×referenceBasis
∇

inputPath←↑⌽⎕ARG
wireInstructions←⎕FIO[49] inputPath
grid←BuildGrid wireInstructions
⎕←Middle grid
coordinates←(1 2 3 2026)(3 2⍴47 30 29 59 56 35) Locate grid
output←(⍕1⊃coordinates),',',⍕2⊃coordinates
output[('¯'=output)/⍳⍴output]←'-'
⎕←output
)OFF
