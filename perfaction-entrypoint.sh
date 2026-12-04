#!/bin/sh
# action.yml passes: -n -t <test-plan-path> -l <results-file> <args>.
# The last argument (the args input) is split on spaces; the others are passed as is.
count=$#
i=0
for arg in "$@"; do
    i=$((i + 1))
    if [ "$i" -eq "$count" ]; then
        extra="$arg"
    else
        set -- "$@" "$arg"
    fi
done
shift "$count"

# Installed at startup by the qainsights/jmeter entrypoint, which also returns JMeter's exit code.
export JMETER_PLUGINS="${INPUT_PLUGINS:-}"

# shellcheck disable=SC2086
exec /entrypoint.sh "$@" ${extra}
