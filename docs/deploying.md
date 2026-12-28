# Deploying

Deployments are automatic. Every time a PR is merged into `main`, the `Deploy` workflow does the following:

- builds the site
- tests it with `htmlproofer`
- deploys it to GitHub Pages

If the build or test fails, nothing is deployed and the live site stays as it is.
