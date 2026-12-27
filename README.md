# Deploy MyWorkID with Azure Developer CLI

Deploy [MyWorkID](https://www.glueckkanja.com/en/security/my-work-id/) to Azure and prepare its Microsoft Entra application objects through a guided `azd` experience.

This template helps an administrator:

- provision the MyWorkID Azure resources with Bicep;
- create or update the required Microsoft Entra application objects;
- deploy a published MyWorkID package without local build tooling;
- configure authentication contexts, branding, Verified ID, TAP, and custom domains;
- rerun DNS and certificate validation safely when propagation takes time.

> This deployment changes Azure resources and Microsoft Entra application objects. Review the requested permissions and authentication-context values before deployment. Conditional Access, DNS, and optional Verified ID setup still require tenant-specific administrator review.

## Quickstart

Install [Azure Developer CLI](https://learn.microsoft.com/azure/developer/azure-developer-cli/install-azd) 1.23.7 or later, PowerShell 7.6 or later, the .NET 11 SDK, and Node.js 26 LTS with npm. Use an account that can deploy the target Azure resources and create the required Entra objects.

From a new empty directory, run:

```powershell
azd init -t nathanmcnulty/azd-myworkid && azd up
```

The template builds the checked-in MyWorkID server and client and deploys the resulting package to .NET 11 App Service. Normal cached or browser authentication is used for Azure and Microsoft Entra.

## What gets deployed

```mermaid
flowchart LR
  Admin[Administrator] --> AZD[azd guided deployment]
  AZD --> Azure[MyWorkID Azure resources]
  AZD --> Entra[Entra applications and permissions]
  Package[Source-built MyWorkID package] --> App[App Service deployment]
  Azure --> App
  Entra --> App
```

The template uses `azd` and Bicep for Azure, lifecycle hooks for Entra configuration, and App Service for the application.

## Administrator choices

| Choice | Default | When to change it |
| --- | --- | --- |
| Authentication contexts | `c50`, `c51`, `c52` | Replace with the tenant's real context IDs before production use |
| Custom domain | None | Enable after the required DNS records can be created |
| Managed certificate | Enabled for a configured subdomain | Disable when TLS is managed externally |
| Reduced-permission flags | Disabled | Use only after reviewing the functionality skipped by each flag |

See the [configuration reference](docs/configuration.md) before changing these values.

## Verify and finish

After `azd up`:

1. Confirm the App Service and supporting Azure resources are healthy.
2. Review the exact Entra application objects and permissions created or updated.
3. Replace the sample authentication-context IDs before enabling their user journeys.
4. Complete the [tenant-specific next steps](next-steps.md), including Conditional Access and optional Verified ID secrets.
5. If a custom domain is waiting for DNS or HTTPS propagation, correct the records and rerun `azd up`.

## Documentation

Inspect setup without rerunning provisioning using the optional PowerShell 7.6+
[read-only setup status](docs/setup-status.md) command.

| Guide | Use it for |
| --- | --- |
| [Architecture](docs/architecture.md) | Components, deployment modes, and trust boundaries |
| [Configuration](docs/configuration.md) | Deployment mode, permissions, domains, certificates, and reruns |
| [Operations](docs/operations.md) | Verification, DNS completion, troubleshooting, and cleanup |
| [Development](docs/development.md) | Source builds and contributor prerequisites |
| [Agent-assisted deployment](docs/agent-assisted-deployment.md) | Safe administrator and agent authority boundaries |
| [Tenant next steps](next-steps.md) | Conditional Access, authentication contexts, domains, and Verified ID |

## Cleanup

Remove the Azure deployment with:

```powershell
azd down --purge
```

Tenant application objects, Conditional Access policies, externally managed DNS, and other tenant configuration are not implicitly removed. Review the exact objects and follow [operations](docs/operations.md#cleanup) before deleting tenant state.

This template packages an upstream product. Review the [MyWorkID documentation](https://github.com/glueckkanja/MyWorkID/wiki/Installation) and its licensing/support terms before production use.

## Local template upgrades

From the initialized project's root, use the helper from a separate trusted
Git checkout of the approved target. The checkout must have both version tags.
Use versions that match the installed source and approved target.

```powershell
../upstream/scripts/Update-Solution.ps1 -Source ../upstream -From v0.0.1-beta -To v0.0.2-beta
```

Review the preview and migration notes before repeating with `-Apply`.
The helper updates project source and preserves `.azure/`, local reports,
and GitHub workflows. Follow [Operations](docs/operations.md) before
any deployment or recovery operation. An installation without a verified
source tag needs manual review.

The original `v0.0.1-beta` source uses the explicit CLI review above.
Release metadata uses a stable predecessor when one exists.

To prepare update metadata, check out the exact approved tag and confirm the
version in `azure.yaml` matches it. Set `NOTES` to the migration guidance.
Choose `routine`, `permissions`, `configuration`, `both`, or `review` when
uncertain, including changes to host-specific configuration.

```powershell
$env:NOTES = '<release and migration guidance>'
python3 scripts/solution_release.py 0.0.2-beta (git rev-parse HEAD) review > azd-solution-update.json
```

The generator describes the previous stable release when one exists. Attach
the notice through the approved release process for the same tag.
