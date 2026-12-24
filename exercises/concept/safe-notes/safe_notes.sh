#!/usr/bin/env bash

# Usage: bash safe_notes.sh <command> [args...]
#
# Commands:
#   write FILE CONTENT        Write CONTENT to FILE with set -C (fail if FILE exists)
#   overwrite FILE CONTENT    Overwrite FILE with CONTENT using >| under set -C
#   patterns TEXT             Print whitespace-separated tokens of TEXT literally (set -f / +f)
#   prepend HEADER [LINE...]  Prepend "NOTE: HEADER" as $1 using set -- and print each line
#   trace LABEL VALUE         Trace printf '%s=%s\n' LABEL VALUE using PS4='+ trace: ' and set -x / +x
#   disable OPT               If OPT (C, e, f, u) is enabled in $-, turn it off and print "disabled: OPT"; else print "already off: OPT"
#   check HELPER [ARG...]     With set -e, run HELPER on each ARG and print "ok: ARG" or "fail: ARG"
#   pipe FIRST SECOND         With set -o pipefail, run FIRST | SECOND and exit with its status
#
# On missing or unknown command, print an error to stderr and exit non-zero.

main() {
    # Save the subcommand from $1 and shift it off.
    # Dispatch with a case statement to handle each command.
    :
}

main "$@"
