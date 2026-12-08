# To do

The work planned on the GitHub SDK. A finished item is deleted from
this list: [CHANGES.md](CHANGES.md) says what was done. The work on the
generators and runners is in openapi-gen's and graphql-gen's own lists.

- **Release 0.1.0**, after openapi-gen's and graphql-gen's packages,
  which these depend on.
- **The read-only live check in CI.** `checks/live/token_check` runs by
  hand, with a token. A fine-grained token that can only read, kept as a
  secret, would let a weekly workflow run it, and notice when GitHub
  changes an answer, as it did when listing a repository's stargazers
  began to need a token. The other checks write to a repository or need
  an App, and stay manual.
