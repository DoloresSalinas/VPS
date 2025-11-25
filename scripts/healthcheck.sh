#!/usr/bin/env bash
URL=${1:-http://127.0.0.1}
HOST_HEADER=${2:-nueva-app.com}


curl -s -o /dev/null -w "%{http_code}\n" -H "Host: $HOST_HEADER" $URL || echo "curl failed"