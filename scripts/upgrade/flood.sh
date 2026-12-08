#!/bin/bash
# Flood Upgrade Script
# Author: liara

readarray -t users < <(_get_user_list)

if ! test -n "$(find /home -mindepth 2 -maxdepth 2 -type d -name '.flood' -print -quit)"; then
    echo_error "Your flood installation is outdated/unsupported. Please reinstall flood"
    exit 1
fi

#shellcheck source=sources/functions/npm
. /etc/swizzin/sources/functions/npm
# New flood releases need a newer Node.js than old installs have
npm_update

echo_progress_start "Upgrading flood"
npm install -g flood >> ${log} 2>&1
echo_progress_done

for user in "${users[@]}"; do
    systemctl try-restart flood${user}
done
