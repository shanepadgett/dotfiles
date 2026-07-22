#!/bin/sh

rdctl="$HOME/.rd/bin/rdctl"

# Rancher Desktop's rcfiles strategy appends its own marked PATH block even
# when ~/.rd/bin is already present. Chezmoi owns that PATH entry instead.
[ -x "$rdctl" ] || exit 0

settings=$("$rdctl" list-settings 2>/dev/null) || exit 0
printf '%s\n' "$settings" | grep -q '"pathManagementStrategy": "manual"' && exit 0

"$rdctl" set --application.path-management-strategy manual >/dev/null
