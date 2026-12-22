# Security Policy

OSDF is early, unfinished software. Security fixes are made on the current
`main` branch and the current browser build; older commits and unofficial
builds are not supported.

## Supported versions

| Version | Supported |
| --- | --- |
| Current `main` | Yes |
| Current browser build | Yes |
| Older commits or unofficial builds | No |

## Reporting a vulnerability

Please do not open a public issue with exploit details, credentials, private
data or a proof of concept that could put users at risk.

Use GitHub's private vulnerability reporting for this repository if it is
available. If it is not available, open a public issue titled "Security
report" asking the maintainer for a private contact route, without including
the sensitive details.

A useful report includes:

- the affected commit or browser build;
- the operating system, browser and Godot version, where relevant;
- the impact and the conditions needed to trigger it;
- minimal reproduction steps;
- whether the issue is already public.

Please allow the maintainer a reasonable chance to investigate and fix the
problem before public disclosure. Reports made in good faith are welcome, and
you will not be penalised for reporting a genuine issue responsibly.

## Scope

Security reports may concern the game code, save handling, browser build,
repository automation or project website. Bugs that only affect gameplay,
visual parity or simulation behaviour should be reported through the normal
issue templates instead.
