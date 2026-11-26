#!/usr/bin/env bash
# A simple reminder checklist. This script does not perform encryption.
set -eu

printf '%s\n' \
  '[ ] OpenSSL encryption completed' \
  '[ ] OpenSSL decryption verified' \
  '[ ] GPG key pair generated' \
  '[ ] GPG encryption completed' \
  '[ ] GPG decryption verified' \
  '[ ] Public-key listing captured' \
  '[ ] Screenshots added and checked for secrets' \
  '[ ] Reflection completed' \
  '[ ] Git commit created and pushed'
