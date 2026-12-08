#!/bin/bash
for i in $(seq 1 20); do
  C=$(curl -s -o /dev/null -w "%{http_code}" https://1433223-ren.github.io/naifrog-christmas-tree/)
  echo "$i $C"
  [ "$C" = "200" ] && exit 0
  sleep 8
done
