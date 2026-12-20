#!/bin/bash
A=2000000000; B=4000000000
for d in 38 62 94 142 206; do
  ./r3moment $d 4999 1 $A $B samp_${d}_4999.txt
  for qc in "343 59" "4913 2267" "12167 3547"; do set -- $qc
    ./r3moment $d $1 $2 $A $B samp_${d}_$1.txt
  done
done
