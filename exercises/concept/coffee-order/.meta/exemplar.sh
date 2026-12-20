#!/usr/bin/env bash

usage() {
    cat <<END_USAGE
Usage: $0 [-h] [-i] [-d] [-s SIZE] [-m MILK] [--] [DRINK...]

Options:
  -h        Show this help message and exit
  -i        Make the drink iced
  -d        Use decaf coffee
  -s SIZE   Set the cup size (default: medium)
  -m MILK   Add milk of the specified type
END_USAGE
}

temp="hot"
caff="regular"
size="medium"
milk=""

while getopts ':hids:m:' opt; do
    case "$opt" in
        h)
            usage
            exit 0
            ;;
        i)
            temp="iced"
            ;;
        d)
            caff="decaf"
            ;;
        s)
            size="$OPTARG"
            ;;
        m)
            milk="$OPTARG"
            ;;
        :)
            printf 'Error: option -%s requires an argument\n' "$OPTARG" >&2
            usage >&2
            exit 1
            ;;
        '?')
            printf 'Error: unknown option -%s\n' "$OPTARG" >&2
            usage >&2
            exit 1
            ;;
    esac
done
shift "$((OPTIND - 1))"

drink="coffee"
if (($# > 0)); then
    drink="$*"
fi

order="Order: $temp $caff $size $drink"
if [[ -n $milk ]]; then
    order+=" with $milk milk"
fi

printf '%s\n' "$order"
