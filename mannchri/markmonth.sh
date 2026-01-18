#!/bin/sh
# set -euo pipefail
MANNCHRI_WHEN_DIR="${MANNCHRI_ETC_DIR}/when"

INDATE=""
if [[ $# -gt 0 ]]; then
    INDATE="$1"
fi


SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

ISODATE=`$SCRIPT_DIR/input-iso-day-check.sh "$INDATE-01"`

year=`date -d $ISODATE +%Y`
month=`date -d $ISODATE +%m`
month_folder="${MANNCHRI_ETC_DIR}${year}/${year}-${month}/"
mkdir -p $month_folder
month_file="${month_folder}${year}-${month}.md"
if [ ! -f $month_file ]; then
  echo "# ${year}-${month}" >$month_file
  echo "" >>$month_file
  l_last_day=$(date -d "$year-$(printf "%02d" $((($month -1)%11 +1)))-01 -1 day" +%d)
  for i in $(seq 01 $l_last_day)
   do
    echo $i
    day_file="${month_folder}${year}-${month}-${i}.md"
    echo $day_file
    semaine=`date -d "$year-$month-$i" +%V`
    weekday=`date -d "$year-$month-$i" +%A`
    if [ ! -f $day_file ]; then
      echo "# ${year}-${month}-${i} ${weekday} (sem. ${semaine}) " >$day_file
      echo " " >>$day_file
    fi
    echo "- [${year}-${month}-${i} ${weekday} (sem. ${semaine})](../../../when/${year}/${year}-${month}/${year}-${month}-$i.md) "  >>$month_file
  done
fi
echo "cd $month_folder"
marktext $month_file  </dev/null &>/dev/null &
# marktext $month_file $month_folder </dev/null &>/dev/null &
