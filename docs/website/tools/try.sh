#!/bin/sh
# try.sh <file.mo> [variable ...]: checks and simulates a model with OpenModelica and prints start and end values
W=$(cd "$(dirname "$0")/.." && pwd); F=$(readlink -f "$1"); shift; T=$(mktemp -d "$HOME/.cache/try-XXXXXX"); cd "$T" || exit 1
M=$(sed -n 's/^\(model\|function\|package\) *\([A-Za-z_0-9]*\).*/\2/p' "$F" | tail -1)
S='for(v) '; { echo 'loadModel(Modelica,{"4.0.0"}); loadFile("'"$W"'/../../TRANSFORM/package.mo"); getErrorString(); loadFile("'"$F"'"); getErrorString();'
echo 'r:=simulate('"$M"',outputFormat="mat"); getErrorString();'; } > a.mos
nice -n 10 timeout 300 omc a.mos > log.txt 2>&1; [ -f "${M}_res.mat" ] || { grep -v '^""$' log.txt | tail -30; rm -rf "$T"; exit 1; }
grep -i 'error\|assert' log.txt | head; echo "model $M"
for v in "$@"; do echo 'r:=readSimulationResult("'"${M}"'_res.mat",{'"$v"'}); print("VAL "+String(r[1,1])+" -> "+String(r[1,size(r,2)])+"\n");' > b.mos; echo "$v: $(nice omc b.mos | sed -n 's/^VAL //p')"; done; rm -rf "$T"
