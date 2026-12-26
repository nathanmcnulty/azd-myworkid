# Development

Administrators should use the default `releaseZip` mode and do not need local build tooling.

## Client tooling

Use .NET SDK 8 and the latest Node.js 26 LTS patch with its bundled npm
for local development, solution builds and `sourceBuild`. From the repository
root, run `nvm install` and `nvm use` with nvm, or select Node.js 26.x with
your version manager. Check `node --version` in the shell or IDE that will
start the build. The client was qualified with Node.js 26.15.1 and npm 11.21.3.

From `src/MyWorkID.Client`, run `npm ci` followed by `npm run build`.
Use `npm run lint` for linting and `npm run dev` for the local Vite server.
Vite reads the ASP.NET development certificate or uses the .NET SDK to
export one. The SPA proxy also starts the client with `npm run dev`.

Test CI, the binary build and CodeQL autobuild select the latest patch
from the root `.nvmrc`. The JavaScript MSBuild SDK can install dependencies
during solution builds and run the client build when collecting publish
assets, even with `ShouldRunBuildScript` disabled for normal compilation.
Both source packaging hooks check Node before replacing staged output.
The deployed App Service runs .NET 8. Node.js is a contributor build tool.

## Source packaging

Select `sourceBuild` only for a local source package. That mode builds `src/MyWorkID.Client` with npm and `src/MyWorkID.Server` with `dotnet publish`, then stages the combined output for `azd deploy`.

Keep contributor tooling, package changes, and release validation separate from the administrator deployment path. Validate the selected upstream version and generated package before publication.

Run `./scripts/Test-SetupStatus.ps1` with PowerShell 7.6+, then the existing
`dotnet restore`, `dotnet build --configuration Release --no-restore` and
`dotnet test --logger "trx;logfilename=testResults.trx"` checks.
Status fixtures perform no authentication, Azure queries or provisioning writes.
