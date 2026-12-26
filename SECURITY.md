# Security

## Reporting a vulnerability

Use **Report a vulnerability** on this repository's [Security tab](https://github.com/nathanmcnulty/azd-myworkid/security) to report suspected vulnerabilities privately. If private reporting is unavailable, contact the repository owner privately through the [GitHub profile](https://github.com/nathanmcnulty). Share only enough information to establish a private channel.

Include the affected template commit, deployment mode (`releaseZip` or `sourceBuild`), potential impact and steps to reproduce with synthetic data. Omit credentials, tokens, tenant identifiers, callback URLs, connection strings and deployment output, even in a private report.

## Supported versions

This repository has no published template releases. The current `main` branch is the development line for template security fixes. There is no commitment to backport fixes to older revisions.

The default `releaseZip` deployment uses an upstream MyWorkID package. That package remains subject to the upstream product's licensing and support terms.

## Response targets

The sole maintainer aims to acknowledge a private report within 7 calendar days of receipt and provide initial triage or next steps within 14 calendar days of receipt. These targets carry no guarantee of emergency coverage, response time or remediation time.

## Safe disclosure

Keep vulnerability details out of public issues and pull requests. Before publishing details, wait for the maintainer to assess the impact and either ship a fix, document a mitigation or agree on a disclosure plan with you.

## Secret handling

Never commit credentials, signing keys, connection strings, or production configuration. Review generated artifacts and logs before publishing them. Use least-privilege identities and rotate any credential that may have been exposed.
