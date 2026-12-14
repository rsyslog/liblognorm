<!-- SPDX-License-Identifier: Apache-2.0 -->
# Relicensing records

liblognorm is being moved to the Apache License 2.0. This directory records
the provenance evidence for that move, so the reasoning behind each header
change can be checked later.

- `grants.yaml` lists the permissions contributors gave to relicense their
  contributions under Apache-2.0. Each entry names the e-mail by date,
  sender, subject and Message-ID, quotes the operative sentence, and lists
  the commits and the lines that `git blame` still attributes to the
  contributor at the reviewed commit. The e-mails are kept in Adiscon's
  licensing records (Rainer Gerhards' mailbox).
- Its `attributions` section maps author identities that do not name the
  real author (such as `root@localhost`) to that author, as decided by the
  maintainer, with the commits and the evidence for the mapping.
- Its `reimplementations` section lists code that had no permission and
  was replaced by an independent implementation instead.

Line counts come from
`git blame -w -M -C --line-porcelain <commit> -- <file>`, counting lines by
author e-mail.
