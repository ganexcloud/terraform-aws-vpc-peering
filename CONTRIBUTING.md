# Contributing

Keep changes focused, preserve the public requester and accepter interfaces, and run the validation workflow before opening a pull request.

## Local validation

```shell
terraform fmt -check -recursive
terraform -chdir=modules/requester init -backend=false
terraform -chdir=modules/requester validate
terraform -chdir=modules/accepter init -backend=false
terraform -chdir=modules/accepter validate
pre-commit run --all-files
```

Use Conventional Commit-compatible pull request titles: `fix`, `feat`, `docs`, `ci`, `chore`, `style`, or `revert`.
