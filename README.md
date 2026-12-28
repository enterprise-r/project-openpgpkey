# openpgpkey

OpenPGP Web Key Directory (WKD) for `@enterprise-r.com`. Pages host:
`openpgpkey.enterprise-r.com`.

The keys are the files in `.well-known/openpgpkey/enterprise-r.com/hu/`, each named by the hu
of its mailbox: the WKD hash of its local part. A key expires and is never deleted, so the
commits it signed keep verifying. `bin/build` assembles the site in `_site/`, with an
`import.sh` for every key, and the Pages workflow deploys it on each push to `main`.

Lookup: `https://openpgpkey.enterprise-r.com/.well-known/openpgpkey/enterprise-r.com/hu/<hu>`

Import all keys:

```sh
curl -fsSL https://openpgpkey.enterprise-r.com/import.sh | sh
```

## Notice for enterprise-R members and bots

This repository is public. Anyone working here follows the stricter public-repository rule at
`r/docs/system/git.md`. Internal details are referenced only as R-Sys paths, never as private
URLs and never by copying their contents.
