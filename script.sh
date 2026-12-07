#!/bin/bash
PORTAL="http://172.20.175.201:8090/httpclient.html"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CREDS="$SCRIPT_DIR/creds.txt"

while true; do
    while IFS=: read -r user pass; do
        [ -z "$user" ] && continue
        echo "Trying $user ..."
        response=$(curl -k -s -d "mode=191&username=${user}&password=${pass}&a=$(date +%s)000&producttype=0" "$PORTAL")
        echo "  -> $response"

        if echo "$response" | grep -qi "success"; then
            echo "✅ Logged in as $user"
            exit 0
        fi
        sleep 1
    done < "$CREDS"
    echo "Cycle done, retrying in 30s..."
    sleep 30
done
