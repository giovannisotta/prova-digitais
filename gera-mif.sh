out="memoria/rom_f.mif"

{
  echo "WIDTH=7;"
  echo "DEPTH=1024;"
  echo "ADDRESS_RADIX=HEX;"
  echo "DATA_RADIX=HEX;"
  echo
  echo "CONTENT BEGIN"

  for a in {0..15}; do
    for b in {0..3}; do
      for c in {0..15}; do
        addr=$((a*64 + b*16 + c))
        f=$(( a*b + 4*c ))
        printf "  %03X : %02X;\n" "$addr" "$f"
      done
    done
  done

  echo "END;"
} > "$out"
