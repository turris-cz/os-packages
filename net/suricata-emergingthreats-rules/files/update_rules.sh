#!/bin/sh

RULES_URL="https://rules.emergingthreats.net/open/suricata-8.0/emerging.rules.tar.gz"
RULES_MD5_URL="https://rules.emergingthreats.net/open/suricata-8.0/emerging.rules.tar.gz.md5"

PID_FILE="/var/run/suricata/suricata.pid"
RULES_MD5_FILE="/tmp/suricata/rules.md5"

download_rules() {
    cd /tmp/suricata/ || return 1
    curl -sf $RULES_URL | gzip -cd - | tar -xf - rules || return 1
    echo "$1" > $RULES_MD5_FILE
}

reload_suricata() {
    pid="`cat $PID_FILE 2> /dev/null`"
    if [ "$pid" ]; then
        kill -USR2 $pid
    fi
}

md5="$(curl -sf $RULES_MD5_URL)" || exit 1

if [ ! -f $RULES_MD5_FILE ] || [ "$(cat $RULES_MD5_FILE)" != "$md5" ]; then
    download_rules "$md5" && reload_suricata
fi
