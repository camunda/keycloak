# this file is a recipe file for the project

# Pinned commit of camunda/infraex-common-config, which holds the tool installer
installer_ref := "f1d3157ec07445a380eb6894f055c7f57df87580"

# Install the tools of .tool-versions without asdf (https://github.com/camunda/infraex-common-config/blob/main/tooling/README.md)
install-tooling tool_versions_dir="./":
    #!/usr/bin/env bash
    set -euo pipefail
    dir="${CAMUNDA_TOOLS_DIR:-$HOME/.camunda-tools}/installer-{{installer_ref}}"
    if [ ! -d "$dir" ]; then
      mkdir -p "$dir"
      curl -fsSL "https://github.com/camunda/infraex-common-config/archive/{{installer_ref}}.tar.gz" | tar -xz --strip-components=1 -C "$dir"
    fi
    "$dir/tooling/install-tools.sh" -f "{{tool_versions_dir}}.tool-versions"
    echo "Add ${CAMUNDA_TOOLS_DIR:-$HOME/.camunda-tools}/bin to your PATH."

# Install tooling of the current dir (https://just.systems/man/en/working-directory.html)
[no-cd]
install-tooling-current-dir:
    just --justfile "{{justfile()}}" install-tooling "$(pwd)/"
