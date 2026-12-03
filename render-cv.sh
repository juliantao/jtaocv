#!/bin/sh
set -eu
cd "$(dirname "$0")"

private_bin="${XDG_DATA_HOME:-$HOME/.local/share}/R/jtaocv/runtime/4.1.2/bin"
if [ -n "${QUARTO_R:-}" ]; then
  rscript="$QUARTO_R"
  if [ -d "$rscript" ]; then rscript="$rscript/Rscript"; fi
elif [ -x "$private_bin/Rscript" ]; then
  rscript="$private_bin/Rscript"
else
  rscript=$(command -v Rscript)
fi

export QUARTO_R="$rscript"
"$rscript" -e 'renv::restore(prompt = FALSE)'
exec quarto render JulianTaoCV.qmd --execute
