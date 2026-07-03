#!/usr/bin/env bash
set -euo pipefail

echo "homePi public Loader"
echo "Status: In Arbeit / Work in progress. Noch nicht fuer produktiven Einsatz freigegeben."

if [[ "${EUID}" -ne 0 ]]; then
  echo "Bitte mit sudo/root ausfuehren." >&2
  exit 1
fi

REPO_URL="${1:-}"
if [[ -z "${REPO_URL}" ]]; then
  echo "Nutzung: sudo bash install_homepi_adminpanel_public.sh <homePi-public-repo-url>" >&2
  echo "Beispiel: sudo bash install_homepi_adminpanel_public.sh https://github.com/OWNER/homePi.git" >&2
  exit 1
fi

apt-get update
apt-get install -y git jq rsync

WORKDIR="/tmp/homepi-public-install-$$"
rm -rf "${WORKDIR}"
git clone "${REPO_URL}" "${WORKDIR}"

mkdir -p /srv/public/homepi-loader
rsync -a --delete --exclude='.git' "${WORKDIR}/" /srv/public/homepi-loader/
chown -R www-data:www-data /srv/public/homepi-loader
find /srv/public/homepi-loader -type d -exec chmod 755 {} \;
find /srv/public/homepi-loader -type f -exec chmod 644 {} \;

rm -rf "${WORKDIR}"

echo "Installiert nach /srv/public/homepi-loader"
echo "Hinweis: Dies ist nur die oeffentliche Loader-Grundlage, nicht das private Adminpanel."
