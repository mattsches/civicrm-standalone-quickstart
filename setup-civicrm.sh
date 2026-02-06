#!/usr/bin/env bash
set -euo pipefail
ddev config --project-name=civicrm-standalone --project-type=php --composer-root=core --upload-dirs=public/media --php-version=8.4
ddev start -y
ddev exec "curl -LsS https://download.civicrm.org/latest/civicrm-STABLE-standalone.tar.gz -o /tmp/civicrm-standalone.tar.gz"
ddev exec "tar --strip-components=1 -xzf /tmp/civicrm-standalone.tar.gz"
ddev composer require civicrm/cli-tools --no-scripts
ddev exec cv core:install \
    --url='$DDEV_PRIMARY_URL' \
    --db=mysql://db:db@db/db \
    -m loadGenerated=1 \
    -m extras.adminUser=admin \
    -m extras.adminPass=admin \
    -m extras.adminEmail=admin
ddev add-on get vinugawade/ddev-civicrm-cli-tools
ddev add-on get ddev/ddev-phpmyadmin
ddev restart
ddev launch
