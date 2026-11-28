#!/bin/bash
# Install Python and Ansible dependencies used by CI and reviews.
set -e

python -m pip install -U pip wheel setuptools
python -m pip install -r requirements-test.txt
if [ "${MOLECULE_DISTRO:-}" = ubuntu2004 ]; then
    python -m pip install "${LEGACY_ANSIBLE:?Set LEGACY_ANSIBLE from the CI matrix}"
fi
cache=${CI_DEPS_CACHE:-"$HOME/.cache/ci-deps"}/ansible-collections
mkdir -p "$cache"
# Do not let globally installed collections leave the shared cache empty.
ANSIBLE_COLLECTIONS_PATH="$cache" ansible-galaxy collection install -r molecule/resources/requirements.yml -p "$cache"
