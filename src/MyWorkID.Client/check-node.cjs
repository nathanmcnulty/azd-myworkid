// Run before npm in source packaging and in the JavaScript MSBuild project.
const required = require("./package.json").engines.node;
if (process.versions.node.split(".")[0] + ".x" !== required) {
  console.error(`MyWorkID.Client requires Node.js ${required} LTS. Found ${process.version}.`);
  process.exit(1);
}
