#!/bin/sh
# Import the OpenPGP public keys published in this WKD.
set -eu

base=https://openpgpkey.enterprise-r.com/.well-known/openpgpkey/enterprise-r.com/hu

for hu in \
  rpbwt98wzprtcdhi3swi71pii4tydtmq; do
  curl -fsSL "$base/$hu" | gpg --batch --quiet --import
done
