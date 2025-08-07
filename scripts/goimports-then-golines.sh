#!/bin/bash

# Separate args for goimports and golines
goimports_args=()
golines_args=()

# Flag to indicate we're done collecting goimports args
parsing_goimports=true

for arg in "$@"; do
  if [ "$arg" == "--" ]; then
    parsing_goimports=false
    continue
  fi

  if $parsing_goimports; then
    goimports_args+=("$arg")
  else
    golines_args+=("$arg")
  fi
done

# Run the formatters
goimports "${goimports_args[@]}" | golines "${golines_args[@]}"
