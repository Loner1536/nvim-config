#!/usr/bin/env bash
# Find the *.project.json closest to the focused file (passed as $1),
# falling back to any project file in the workspace root ($PWD).
set -e

focused="${1:-}"
project_dir=""
project_file=""

# Walk up from the focused file's directory to find the nearest project file.
if [ -n "$focused" ] && [ -f "$focused" ]; then
    dir=$(dirname "$focused")
    while [ "$dir" != "/" ]; do
        match=$(find "$dir" -maxdepth 1 -name "*.project.json" | head -1)
        if [ -n "$match" ]; then
            project_dir="$dir"
            project_file=$(basename "$match")
            break
        fi
        # Stop walking up once we hit the workspace root (cwd).
        [ "$dir" = "$PWD" ] && break
        dir=$(dirname "$dir")
    done
fi

# Fallback: any project file anywhere under the workspace root.
if [ -z "$project_file" ]; then
    match=$(find "$PWD" -maxdepth 4 -name "*.project.json" | head -1)
    if [ -n "$match" ]; then
        project_dir=$(dirname "$match")
        project_file=$(basename "$match")
    fi
fi

if [ -z "$project_file" ]; then
    echo "rojo-sourcemap: no *.project.json found" >&2
    exit 1
fi

cd "$project_dir"

# Pre-create any $path directories referenced in the project file so rojo
# doesn't error on missing paths before the project has been compiled.
grep -o '"[^"]*"' "$project_file" | tr -d '"' | grep -v '^\$\|^{' | while read -r p; do
    [ -n "$p" ] && mkdir -p "$p" 2>/dev/null || true
done

exec ~/.rokit/bin/rojo sourcemap --watch --include-non-scripts --output sourcemap.json "$project_file"
