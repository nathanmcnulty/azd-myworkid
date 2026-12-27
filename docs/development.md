# Development

The deployment and CI artifact builds use PowerShell 7.6+, .NET SDK 11, and Node.js 26 LTS with npm. The package hook builds `src/MyWorkID.Client` with npm, publishes `src/MyWorkID.Server` with locked NuGet dependencies, and stages the combined output in `deploy/web/.azd/dist`.

Run `azd package web --output-path ./myworkid.zip` in an initialized local environment to inspect the deployment archive before provisioning.

Run `./scripts/Test-SetupStatus.ps1` with PowerShell 7.6+, then the existing
`dotnet restore`, `dotnet build --configuration Release --no-restore` and
`dotnet test --logger "trx;logfilename=testResults.trx"` checks. Validate client
build changes with `npm ci` and `npm run build` from `src/MyWorkID.Client`.
Status fixtures perform no authentication, Azure queries or provisioning writes.
