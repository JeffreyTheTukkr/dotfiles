#!/usr/bin/env bash

dir=$(jq -r '.cwd // empty')
root=$(git -C "${dir:-$PWD}" rev-parse --show-toplevel 2>/dev/null) || exit 0

case "$root" in
    "$HOME"/code/*/*) ;;
    *) exit 0 ;;
esac

rel=${root#"$HOME"/code/}
org=${rel%%/*}
repo=${rel#*/}
repo=${repo%%/*}
docs="$HOME/.claude/project-docs/$org-$repo"
doc="$docs/CLAUDE.md"

[[ -f "$doc" ]] || exit 0

size=$(wc -c <"$doc" | tr -d ' ')
if ((size > 8000)); then
    echo "WARNING: $doc is $size bytes. Hook output over about 10 KB is cut to a 2 KB preview, so read the file in full now, and move detail out of it into topic files in $docs before you add anything."
    echo
fi

echo "Project docs from $doc (detail docs, runbooks and plans live next to it in $docs; read them when the task touches their topic):"
echo
cat "$doc"
