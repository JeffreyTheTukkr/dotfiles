#!/bin/sh
"${HERDR_BIN_PATH:-/opt/homebrew/bin/herdr}" workspace list | jq -r '
    def bold:
        explode
        | map(
            if . >= 97 and . <= 122 then . + 120205
            elif . >= 65 and . <= 90 then . + 120211
            elif . >= 48 and . <= 57 then . + 120764
            else . end
        )
        | implode;
    .result.workspaces
    | map(
        ({blocked: "! ", working: "◐ ", done: "✓ ", idle: "○ "}[.agent_status] // "")
        + (if .focused then "\(.number) \(.label)" | bold else "\(.number) \(.label)" end)
    )
    | join("   ")
'
