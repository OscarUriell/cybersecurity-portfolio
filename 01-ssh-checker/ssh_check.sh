#!/usr/bin/env bash
# Read-only check of SSH (Secure Shell) server settings. Changes nothing.
# Usage: sudo ./ssh_check.sh            (checks the settings sshd is using)
#        ./ssh_check.sh FILE            (checks a saved copy of "sshd -T" or a simple config)

if [ -n "$1" ]; then
    [ -r "$1" ] || { echo "Cannot read file: $1" >&2; exit 2; }
    settings=$(cat -- "$1")
else
    settings=$(sshd -T 2>/dev/null) || { echo "Could not run 'sshd -T'. Try with sudo." >&2; exit 2; }
fi

problems=0

# check NAME WANTED ADVICE
check() {
    value=$(printf '%s\n' "$settings" | awk -v k="$1" 'tolower($1)==k {print tolower($2); exit}')
    if [ -z "$value" ]; then
        echo "UNKNOWN  $1 is not listed"
        problems=$((problems+1))
    elif [[ "$value" =~ ^($2)$ ]]; then
        echo "OK       $1 $value"
    else
        echo "WEAK     $1 $value -> $3"
        problems=$((problems+1))
    fi
}

check permitrootlogin        "no"           "set PermitRootLogin no"
check passwordauthentication "no"           "set up SSH keys first, then PasswordAuthentication no"
check permitemptypasswords   "no"           "set PermitEmptyPasswords no"
check x11forwarding          "no"           "set X11Forwarding no if you do not need it"
check maxauthtries           "[1-4]"        "set MaxAuthTries 4 or lower"

echo "Checks needing attention: $problems"
[ "$problems" -eq 0 ]
