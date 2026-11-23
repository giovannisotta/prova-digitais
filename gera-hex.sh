#! /bin/bash

out="memoria/rom_f.hex"

{
  for a in {0..15}; do
    for b in {0..3}; do
      addr=$(( a*64 + b*16))
      printf ":10%04X00" "$addr"
      sum=$(( 16 + (addr >> 8) + (addr & 255 ) ))

      for c in {0..15}; do
        f=$(( a*b + 4*c ))
        printf "%02X" "$f"
        sum=$(( sum + f ))
      done

      printf "%02X\n" $(( (256 - (sum & 255)) & 255 ))
    done
  done
echo ":00000001FF"
} > $out
