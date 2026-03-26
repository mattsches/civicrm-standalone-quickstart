#!/usr/bin/env bash
set -euo pipefail
ddev config --project-name=civicrm-drupal --project-type=drupal10 --docroot=web --php-version=8.4
ddev start -y
ddev composer create-project "drupal/recommended-project:^10"
ddev composer require drush/drush
ddev drush site:install --account-name=admin --account-pass=admin -y
ddev composer config extra.enable-patching true
ddev composer require civicrm/civicrm-{core,packages,drupal-8}  #confirm all prompts with yes
ddev composer require civicrm/cli-tools
ddev add-on get vinugawade/ddev-civicrm-cli-tools
cp _assets/.ddev/nginx/civicrm-fonts-cors.conf .ddev/nginx/civicrm-fonts-cors.conf  #fixes issue with CORS when loading fonts
ddev restart
mkdir -p web/sites/default/files/civicrm/l10n/de_DE/LC_MESSAGES
curl -Lss -o web/sites/default/files/civicrm/l10n/de_DE/LC_MESSAGES/civicrm.mo https://download.civicrm.org/civicrm-l10n-core/mo/de_DE/civicrm.mo
ddev exec 'CIVICRM_L10N_BASEDIR=/var/www/html/web/sites/default/files/civicrm/l10n cv core:install --cms-base-url="https://civicrm-drupal.ddev.site" --db="mysql://db:db@db/db" --lang="de_DE"'
ddev launch
