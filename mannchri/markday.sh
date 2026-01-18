#!/run/current-system/sw/bin/bash
##!/usr/bin/env bash
# set -euo pipefail
MANNCHRI_WHEN_DIR="${MANNCHRI_ETC_DIR}/when"

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"


while getopts ":d:t:h:" opt; do
  case $opt in
    d) ARG_DATE="$OPTARG"
    ;;
    t) ARG_TOPIC="$OPTARG"
    ;;
    h) ARG_HELP="$OPTARG"
    ;;
    \?) echo "Invalid option -$OPTARG" >&2
    exit 1
    ;;
  esac

  case $OPTARG in
    h) echo ""
      echo "usage : ./$0 [-d yyyy-mm-dd] [-t un_sujet]"
      echo ""
      exit 1
    ;;
    -*) echo "Option $opt needs a valid argument"
    exit 1
    ;;
  esac
done

INDATE="$ARG_DATE"
TOPIC="-$ARG_TOPIC"
if [ "$TOPIC" = "-" ]
then
  TOPIC=""
fi

ISODATE=`$SCRIPT_DIR/input-iso-day-check.sh "$INDATE"`

year=`date -d "$ISODATE" +%Y`
month=`date -d "$ISODATE" +%m`
day=`date -d "$ISODATE" +%d`
FOLDER_PATH="${MANNCHRI_WHEN_DIR}/$year/$year-$month"
mkdir -p $FOLDER_PATH
FILE_BASENAME="$year-$month-$day$TOPIC"
FILE_PATH="$FOLDER_PATH/$FILE_BASENAME.md"
if [ ! -f $FILE_PATH ]; then
   echo "# $FILE_BASENAME" >$FILE_PATH
   echo "" >>$FILE_PATH
fi
echo "$FOLDER_PATH"
marktext $FILE_PATH  </dev/null &>/dev/null &
#if ! command -v kdotool >/dev/null 2>&1
#then
#    echo "Installation kdotool"
#    exit 1
#else
#  sleep 3s
#  WINDOW_MARKTEXT="`kdotool search --limit 1 --name $FILE_BASENAME`"
#  WINDOW_DOLPHIN="`kdotool search --limit 1 --name $FOLDER_PATH`"
#  if [ "$WINDOW_DOLPHIN" = "" ]
#  then
#    # dolphin --new-window --select "$FILE_BASENAME.md" "$FOLDER_PATH/"  </dev/null &>/dev/null &
#    dolphin --new-window --qwindowgeometry 0x0+420+1080 "$FOLDER_PATH/"  </dev/null &>/dev/null &
#    sleep 3s
#    WINDOW_DOLPHIN="`kdotool search --limit 1 --name $FOLDER_PATH`"
#  fi
#  # echo $WINDOW_MARKTEXT $WINDOW_DOLPHIN
#  kdotool windowsize $WINDOW_DOLPHIN 420 1080
#  kdotool windowmove $WINDOW_DOLPHIN 0 0
#  kdotool windowraise $WINDOW_DOLPHIN 
#  kdotool windowsize $WINDOW_MARKTEXT 1500 1080
#  kdotool windowmove $WINDOW_MARKTEXT 420 0
#  kdotool windowraise $WINDOW_MARKTEXT 
#fi
# marktext $FILE_PATH $FOLDER_PATH </dev/null &>/dev/null &
