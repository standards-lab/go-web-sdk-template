# Service

Generated from [go-web-sdk-template](https://github.com/standards-lab/go-web-sdk-template).

## After generation

Three steps localize the service's identity:

1. Rename `envPrefix` in `internal/config/config.go` — the single constant every `APP_*`
   environment-variable name derives from.
2. Rename the `APP_ENV` key in `mise.toml`'s `[env]` block to follow the prefix.
3. Rewrite this README for the service.

Licensing and release automation are yours to define; CI arrives working (`.github/workflows/ci.yml`).

## Getting started

[mise](https://mise.jdx.dev/) provisions the toolchain and runs the tasks:

```sh
mise trust && mise install
mise run serve
```

The service logs `server ready` on `localhost:8080` (the `local` overlay binds loopback and runs
debug logging). From a second shell:

```sh
curl localhost:8080/healthz   # 200 {"status":"ok"}
curl localhost:8080/readyz    # 200 {"status":"ready","checks":[...]}
```

Ctrl-C drains in-flight requests and exits with `server stopped`.

## Tasks

Each task runs the command in its row. The plain commands work without mise. The scripts
behind `check`, `currency`, and `upgrade` read the module list (`GO_MODULES`), the held pins
(`HOLDS`), and the project root (`MISE_PROJECT_ROOT`) that mise sets, so run those tasks through
mise:

| Task | Command | What it does |
|------|---------|--------------|
| `mise run check` | `bash scripts/check.sh` | The one read-only check, as CI runs it: build, vet, `gofmt -l`, `go fix -diff`, `go mod tidy -diff`, `go test -race`, and `golangci-lint run`, one step script each under `scripts/check/`, stopping at the first that fails; then `lint-context` and `lint-references` at the project root and, when the project is nested in a git repository, at its top level |
| `mise run currency` | `bash scripts/currency.sh report` | Report every mise tool, go directive, toolchain line, direct and tool requirement, and action pin behind its latest, a held one with its reason, exiting non-zero when any it reports is not held |
| `mise run upgrade` | `bash scripts/currency.sh upgrade` | Bump the mise tools, then each module's go directive (with no toolchain line) and direct and tool requirements, with a tidy, then the action pins of the project's workflows and, when the project is nested, the git top level's, skipping a held pin; rewrites `mise.toml`, `go.mod`, `go.sum`, and the workflows |
| `mise run build` | `go build -o bin/ ./...` | Build the service's commands into the git-ignored `bin/` |
| `mise run integration` | `go test -race -count=1 -tags integration ./integration/` | Run the integration tier against the built service |
| `mise run fmt` | `gofmt -w .` | Format the source |
| `mise run tidy` | `go mod tidy` | Reconcile module requirements |
| `mise run serve` | `go run ./cmd/server` | Run the service locally |

Every task is inline and runs its script through `bash`, so a generated copy runs every task
even though `gonew` writes its files without the executable bit.

`HOLDS`, in `mise.toml`'s `[env]`, lists the pins `currency` and `upgrade` hold back, one
`<name> <pinned>: <reason>` line each; it starts empty.

The agent tasks `test`, `vet`, and `lint` each run one step script of the check.
`mise.agent.toml`, the `agent` profile, defines them, and mise loads it only where
`MISE_ENV=agent` is set; `.claude/settings.json` sets it for Claude Code.

`lint-context` and `lint-references` are marathon's context and reference lints, which `mise.toml`
pins from `standards-lab/claude-plugins`; `lint-references` reads the repository's files through
git, so run `git init` first.

## Testing

Two tiers. The unit tier is hermetic and runs on every pull request: `go test -race ./...`,
touching no service, network, or disk. The integration tier is the `integration` package: an
untagged harness that builds `cmd/server` once, runs it as a subprocess configured by `APP_*`
variables on a port it reserved, and drives it through its HTTP surface, over the toolkit the
SDKs ship for the purpose (go-core's `process/processtest`, go-web-sdk's `webtest`). Under the
`integration` build tag, the suite asserts the service's behavior through its API. It runs on
merge to main and on demand, below the per-PR rate by design; a release is cut only from a main
whose run has passed.

Tests are black-box: a package's unit tests live in its `test/` directory
(`internal/app/test/`, `internal/config/test/`), in the package's `_test` package, which
golangci-lint's `testpackage` enforces, driving the exported API. `export_test.go` is the one
white-box file allowed, and only to export a clock or probe hook the API cannot reach
deterministically; it and the tests that use its hook stay beside the source. `cmd/server` has
no unit tests: the integration tier runs it as a subprocess, including a start with an invalid
configuration value, which exits nonzero.

`internal/app`'s graph tests check the composition itself. Each `Nodes` field names its node
(go-core's `graphtest.CheckNames`). A Build of the root set, `App.Roots` plus the lifecycle
configuration node, builds exactly what `Run` builds; in it the server is alone in the top layer,
a reactor sits below the server by its membership of the reactors group alone, and no order
between nodes is dropped but one: the server's order after the reactors group, while the group
is empty. Each check is shown failing on a fixture that breaks it, with the layer table.

The template's suite asserts the baseline: boot, both probes, and the drain. As the build points
fill in, each capability adds its cases beside them, and the first backing service brings its
compose stack: the task then boots that stack as an isolated compose project on its own port,
runs the suite, and tears it down with its volume on exit, so a developer's stack and data are
never touched. The reference service shows the shape.

## Configuration

Configuration layers in a fixed precedence, later sources winning:

1. `config.json` — the base file, every knob at its default.
2. `config.<APP_ENV>.json` — the environment overlay; `mise.toml` sets `APP_ENV=local`, which
   activates the committed `config.local.json` (loopback host, debug logging).
3. `secrets.json`, `secrets.<APP_ENV>.json` — gitignored secret layers.
4. `APP_*` environment variables — the final override:
   - `APP_LOG_LEVEL`, `APP_LOG_FORMAT`
   - `APP_SERVER_HOST`, `APP_SERVER_PORT`, the four server timeout variables, and
     `APP_SERVER_TRANSFER_RATE`
   - `APP_READS_DEFAULT_SIZE`, `APP_READS_MAX_SIZE`
   - `APP_SHUTDOWN_TIMEOUT`

Every file is optional — a deployment can run on the base file and environment variables alone,
or on environment variables only. Each file present decodes strictly: a key the `Config` types do
not declare fails the load.

## Building out the service

The composition root, `internal/app`, is laid out as one file per layer of the architecture,
and those files are the build points:

- `infrastructure.go` for the services the application composes on
- `admin.go` for the administrative services
- `domain.go` for the domain services
- `reactors.go` for the process-lifetime entry points an occurrence drives
- `middleware.go` for the router-level middleware

[Building out the service](docs/building-out.md) covers how the layer files define and mount
their nodes, and walks through adding a domain service, an infrastructure service, an admin
service, a reactor, middleware, and configuration.
