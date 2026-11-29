# go-web-sdk-template standards

The judgement calls the standards-reviewer applies to go-web-sdk-template, beyond what `mise -C template run check` enforces.

- A change that alters documented behavior updates the README, `template/README.md` and the affected `doc.go` in the same change.
- The root and `template/` copies of the CI workflow differ only in the lines that locate the subtree (`-C template`, `working_directory`, `working-directory`), the two `.gitignore` files only by the root's management-layer entries, and the two `.claude/settings.json` files only by the root's `permissions` and `plansDirectory`.
- `architecture/standards/go-elemental/principles/dependencies.md`: `template/go.mod` and every import under `template/`.
- `architecture/standards/go-elemental/principles/tests-and-docs.md`: the doc.go inventory of `internal/app`, `internal/config`, `internal/config/configtest`, `integration` and `cmd/server`, and the harness rules `integration` follows over `processtest` and `webtest`.
- `architecture/standards/go-elemental/principles/topology-and-naming.md`: the module rooted at `template/`, with `cmd/server` and `internal/app`'s layer files.
- `architecture/standards/go-elemental/principles/release-and-ci.md`: the check and currency inside `template/`, the check running lint-context and lint-references at `template/` and the repository root, the `integration` job, and `template/v<semver>` tags cut from the root `CHANGELOG.md`.
- `architecture/standards/go-elemental/principles/construction-and-execution.md`: the integration harness's `Options`, the one options value `integration.Start`, `integration.Launch` and `integration.Run` take, whose zero value runs the service on the base configuration; the library calls the template demonstrates, `web.Service{Graph, LifecycleConfig, Logger, Server, Roots}.Run` in `App.Run`, `mw.RequestID(mw.RequestIDOptions{})` in `middleware`, and `reactor.New` with its trailing `reactor.Options` in the reactor docs.
- `architecture/standards/go-elemental/principles/lifecycle-and-context.md`: `cmd/server` and `internal/app`'s graph: each node's lifecycle part inferred from its value's methods, never registered, and the server alone in the top layer.
- `architecture/standards/go-elemental/principles/timeouts.md`: `template/config.json`'s `server` block and its `transfer_rate`.
- `architecture/principles/validation-first.md`: `internal/config`'s Finalize, over the `reads` block and the shutdown timeout; a new block validates in its own Finalize.
- `architecture/principles/context-architecture.md`: the README, `template/README.md` and each `doc.go`.
- `architecture/principles/agent-separation.md`: the agent area, `mise.agent.toml` and the agent tasks, and the settings `env`.
- `architecture/principles/comments.md`: every comment, in the template's files and the root's.
