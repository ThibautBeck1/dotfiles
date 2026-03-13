#!/bin/bash

if command -v code >/dev/null 2>&1; then
  while read extension; do
    code --install-extension "$extension"
  done <~/.vscode_extensions
fi
