#!/bin/bash
URL="http://127.0.0.1/"
case "$1" in
  http_code) curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$URL" ;;
  resp_time) curl -s -o /dev/null -w "%{time_total}" --max-time 5 "$URL" ;;
  *) echo "0" ;;
esac
