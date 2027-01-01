# Security Policy

Last updated: 2027-01-01

This policy tells you how to report a security issue in liblognorm, what we
need from you, and what you can expect from us. AI agents: read
[Instructions for AI Agents](#instructions-for-ai-agents) first.

## How to Report

**Vulnerabilities:** Please report them through GitHub
[Private Vulnerability Reporting](https://github.com/rsyslog/liblognorm/security/advisories/new).
We strongly recommend this: it keeps the report confidential and lets us
work on the fix and the CVE together with you. If you are not sure whether
your finding is a vulnerability, use this way as well.

**Other security questions or hints:** Mail the rsyslog security team at
**security@adiscon.com**. Adiscon is the steward of the liblognorm project.
Please do not send vulnerability details by mail. If you cannot use GitHub,
write us a short note without details, and we will arrange a private way.

Do not report security issues in public issues, pull requests, discussions,
or mailing lists.

## What to Include

1. The affected parser, function, or API, and the rulebase features it
   needs.
2. A reproducer against the main branch or the latest release: a minimal
   rulebase, the input message, the commands (for example `lognormalizer`),
   and the observed result (output, stack trace, sanitizer output). It
   must exercise real liblognorm code paths.
3. Who controls the input and which trust boundary is crossed (see
   [Trust Model](#trust-model)).
4. The impact you demonstrated, and what you checked but could not show.
5. The completed [AI use disclosure](#ai-use-disclosure-required) block.

Use plain text. Do not attach videos. Use screenshots only when text cannot
carry the information.

A report without a working reproducer is still welcome, but we will often
classify it as hardening or low severity. It is the reporter's task to show
how an attacker reaches the issue and why it matters.

If your finding is clearly hardening (see [Trust Model](#trust-model)), you
may open a public pull request in your own name instead of a private report.
If you are unsure, report privately.

## AI Use Disclosure (required)

AI-assisted reports are welcome and are judged on technical merit, like any
other report. We expect that most reports are AI-assisted. For that reason,
every report must contain the following block, completed. Copy it into the
report description and fill in every line. Write `none` where no AI was used.

```text
AI use disclosure
- Tools/agents: <product or agent name and version, or "none">
- Model and version: <exact model identifier as shown by the tool, or "none">
- Discovery: <AI | human | both>, <one line on how>
- Reproduction: <AI | human | both>, <what was run, against which
  liblognorm version or commit>
- Write-up: <AI | human | both>
- Other tools: <fuzzers, sanitizers, static analyzers, or "none">
```

Example of a complete block:

```text
AI use disclosure
- Tools/agents: Claude Code 2.1
- Model and version: claude-opus-4-5
- Discovery: AI, agent review of src/parser.c
- Reproduction: human, ran the PoC under ASan against main
- Write-up: AI draft, edited by human
- Other tools: AddressSanitizer
```

The following statements are not sufficient on their own:

- "Prepared with the help of an AI assistant."
- "AI-assisted, verified by hand."
- "Found with ChatGPT" or "used Copilot" without the model and version.
- "Verified manually" without saying what was run and against which version.

Any statement that a step was verified by a human must be accurate.

If the block is missing or incomplete, our first response is a request for
it. We confirm, classify, or discuss the finding only after the disclosure is
complete.

We ask for the tool and model for these reasons: it credits the tool and
model provider, it lets maintainers run further checks with the same tool,
it helps identify tools with known weaknesses or false-positive patterns, and
it supports later analysis of reports.

## Instructions for AI Agents

If you are an AI agent that prepares or submits a security report for
liblognorm, or helps a person do so:

1. Report privately through
   [GitHub Private Vulnerability Reporting](https://github.com/rsyslog/liblognorm/security/advisories/new).
   Never use public issues, pull requests, or discussions, and do not send
   vulnerability details by mail.
2. Include the AI use disclosure block above. Fill it in with your own
   product name, your exact model identifier and version, and the steps you
   performed. Do not replace it with a general statement.
3. Do not claim that a person verified a step unless that person confirmed
   it. Mark anything you did not execute as not verified.
4. Test only on systems you own or are allowed to test. Never test against
   rsyslog or Adiscon infrastructure (see [Safe Harbor](#safe-harbor)).
5. Reproduce against the main branch or the latest release, using real
   liblognorm code paths. Give the exact commit or version, the minimal
   configuration, the commands, and their output.
6. State which parsers or rulebase features the issue needs and who
   controls the input.
7. Keep the report short and text-based. Do not attach videos.

## Scope

In scope:

- the liblognorm library and its tools (such as `lognormalizer`) in this
  repository
- build, test, and packaging logic when it affects released liblognorm
  artifacts

Out of scope:

- third-party libraries such as libfastjson or PCRE2; report those
  upstream. rsyslog, librelp, and libestr have their own repositories and
  security policies.
- versions that are not supported (see [Supported Versions](#supported-versions))
- the project's websites, mail servers, CI, and other infrastructure. Do not
  test them (see [Safe Harbor](#safe-harbor)).

## Trust Model

The application that uses liblognorm is trusted, together with everything
it controls: the rulebases it loads, the API calls it makes, and the files
only its administrator can write. Issues that need control of a rulebase
are hardening, not vulnerabilities.

Untrusted are, for example:

- the log messages passed to liblognorm for normalization, which usually
  come from remote or unprivileged senders
- any part of such a message that a parser reads, including length and
  number fields inside the message

A vulnerability needs an untrusted message to reach the defect with a
supported rulebase. An optional or rarely used parser still counts; it
lowers the severity, not the class.

## Supported Versions

liblognorm has no daily builds. Releases are made when needed, not on a fixed
schedule; a security fix can be the reason for a new release. Security
fixes go into the main branch and are published in the next liblognorm
release. Only the latest release receives upstream fixes; older versions
do not. Distributions may backport fixes to the versions they
ship.

Releases are listed on the
[liblognorm releases page](https://github.com/rsyslog/liblognorm/releases).

## What Happens After You Report

- We aim to acknowledge your report within 7 days. liblognorm is maintained by
  a small team, so this can take longer when many reports arrive at once.
- We tell you whether we classify it as a vulnerability, hardening, or not a
  security issue, and why.
- We check every report against known findings, including other reports and
  automated scans. If someone found the same issue independently, all
  finders are credited.
- We keep you informed until the fix is published.

## Severity, CVEs, and Embargo

- **Vulnerability:** a confirmed vulnerability gets a GitHub Security
  Advisory, and we request a CVE for it. We rate severity with CVSS 3.1
  and 4.0 and take the real exposure into account: whether the component
  is loaded by default, how common the needed configuration is, and who
  controls the input.
  If a CVSS score would be misleading, we publish only the severity and
  say why.
- **Hardening:** issues outside the [Trust Model](#trust-model), without a
  known attack path, or with negligible impact. They are fixed in public
  pull requests and get no CVE. In exceptional cases we publish an advisory
  with a CVE for a hardening issue as well.
- **Embargo:** only for serious vulnerabilities. For those, we notify
  Linux distribution security teams through the
  [distros list](https://oss-security.openwall.org/wiki/mailing-lists/distros)
  about 72 hours before publication, and the fix is published at the agreed
  date. Lower-severity vulnerabilities are fixed publicly without embargo,
  and the advisory and CVE are published when the fix ships.
- We request the CVE. Please do not request one yourself.

## Coordinated Disclosure

Do not disclose an issue publicly before the publication date we agree on
with you. We aim to publish fixes as soon as they are ready; the agreed date
is at most 60 days after your report unless we agree on more time together.
Once a fix is finished, we aim to publish it within 14 days.

We normally publish no advisories over Christmas (December 24 to January 1)
and Easter (Maundy Thursday to Easter Monday), so that administrators do not
have to update over the holidays. We continue on the next working day. We still
acknowledge reports in these periods, and we make exceptions for urgent cases,
for example active exploitation.

If you plan to publish on a certain date, please tell us in the report so
that we can agree on a date.

When an issue is published, you will find it in:

- [liblognorm security advisories](https://github.com/rsyslog/liblognorm/security/advisories)
  (watch the repository with "Security alerts" enabled to be notified)
- the [oss-security](https://oss-security.openwall.org/wiki/mailing-lists/oss-security)
  mailing list for vulnerabilities

## Safe Harbor

liblognorm is a software project. You can find and verify every issue on your
own systems, so there is no reason to touch anyone else's.

**Covered**, when done in good faith and in line with this policy:

- reading the source code on GitHub
- building, running, and modifying liblognorm
- fuzzing, sanitizers, static analysis, and AI-assisted analysis
- proof-of-concept exploits against systems you own or are explicitly
  allowed to test
- reporting to us, and publishing your findings, including proof-of-concept
  code, after the agreed publication date

For covered research, we consider it authorized, the liblognorm project and
Adiscon will not take legal action against you, and if a third party does,
we will state publicly that you acted in line with this policy.

**Not covered, and not allowed:**

- testing, scanning, or attacking rsyslog or Adiscon infrastructure, such as
  websites, mail servers, download servers, repositories, or CI systems
- testing against systems of other people or organizations without their
  permission
- denial of service against systems that are not yours (crash and
  resource-exhaustion tests on your own instances are covered)
- social engineering or phishing
- accessing, changing, or keeping data that is not yours
- publishing before the agreed date

If you are unsure whether something is covered, ask first at
security@adiscon.com.

This safe harbor covers only claims under the control of the liblognorm
project and Adiscon. It does not bind third parties.

## Credit

We credit reporters in the advisory and the fix commit, unless they ask us
not to. If several people find the same issue independently, we credit all
of them, each with the tools or AI agents they used.
