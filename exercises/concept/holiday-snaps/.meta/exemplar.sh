#!/usr/bin/env bash

task=$1
shift

case $task in
    title)
        file=${1##*/}
        echo "${file%.*}"
        ;;

    tidy)
        name=${1,,}
        name=${name// /_}
        echo "${name/%.jpeg/.jpg}"
        ;;

    taken)
        stamp=${1#IMG_}
        stamp=${stamp%%_*}
        if (( ${#stamp} == 8 )); then
            echo "${stamp:0:4}-${stamp:4:2}-${stamp:6}"
        else
            echo "unknown date"
        fi
        ;;

    caption)
        place=${1:-unknown place}
        year=$2
        echo "${place^}${year:+ ($year)}"
        ;;

    untag)
        tag=$1
        name=$2
        echo "${name#"$tag"}"
        ;;

    store)
        album=${1:?missing album name}
        echo "$album/$2"
        ;;
esac
