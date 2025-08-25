#!/usr/bin/env bash
set -e
shopt -s nullglob
echo "Compile Starting"

BASE="/home/nsr-testserver/share/nsr_content/web_based/webapps/src/ROOT/WEB-INF/classes"
LIB="/home/nsr-testserver/share/nsr_content/web_based/lib/*"
CP="$LIB:$BASE"

for dir in admin bbs filebackup filetransfer member payment user; do
  files=("$BASE/$dir/"*.java)
  if (( ${#files[@]} )); then
    javac -encoding UTF-8 -cp "$CP" -d "$BASE" "${files[@]}"
    echo "compiled: $dir"
  else
    echo "skip: $dir (no .java)"
  fi
done

echo "Compile Ending"

cd /home/nsr-testserver/share/nsr_content/web_based/bin
./shutdown.sh
./startup.sh