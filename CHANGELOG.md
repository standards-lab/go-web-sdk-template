# Changelog

All notable changes to the `github.com/standards-lab/go-web-sdk-template/template` module are
documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the module adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html). A
generated service starts its own changelog; this one records the template's.

## [Unreleased]

## [v0.18.0] - 2026-12-10

A generated service takes the organization's shared currency script: `currency` and `upgrade`
both run `scripts/currency.sh`, which reports or moves every trailing pin but one the `HOLDS`
list holds. The module depends on `github.com/standards-lab/go-core v0.15.0` and
`github.com/standards-lab/go-web-sdk v0.22.0`.

### Changed

- The go-core pin moves to v0.15.0 (from v0.14.0) and the go-web-sdk pin to v0.22.0 (from
  v0.20.0); nothing in the template changes.
- `currency` and `upgrade` run the shared `scripts/currency.sh` through `bash`, in its `report`
  and `upgrade` modes. `currency` reports every mise tool, go directive, toolchain line, direct
  and tool requirement, and action pin behind its latest, and a held one with its reason.
  `upgrade` bumps the mise tools, then each module's go directive and requirements, with a
  tidy, then the action pins of the project's workflows and, when the project is nested, the
  git top level's, skipping a held pin.
- `mise.toml`'s `[env]` carries `HOLDS`, the list of held pins, empty.
- CI's workflow runs `jdx/mise-action` v5.6.0 (from v5.4.0).
- `mise.toml` pins marathon 0.27.0 (from 0.25.0), Go 1.27.5 (from 1.27.4), and golangci-lint
  2.16.0 (from 2.15.0).

### Removed

- `scripts/upgrade.sh`, which `scripts/currency.sh upgrade` replaces.

### Migrating from v0.17.0

A generated service that takes this release:

- Replaces its `scripts/currency.sh` with the template's, deletes `scripts/upgrade.sh`, and
  points its tasks at the script's modes: `currency` runs `bash scripts/currency.sh report` and
  `upgrade` runs `bash scripts/currency.sh upgrade`.
- Adds `HOLDS` to `mise.toml`'s `[env]`: one `<item> <pin>: <reason>` line per pin it holds
  back, or none.
- Takes go-web-sdk v0.22.0, whose `web.DecodeJSON` answers 400 to a body with invalid UTF-8 or
  an unpaired surrogate escape, so a handler that accepted such a body now rejects it. The
  [go-web-sdk CHANGELOG](https://github.com/standards-lab/go-web-sdk/blob/main/CHANGELOG.md)
  lists v0.21.0's and v0.22.0's other changes.

## [v0.17.0] - 2026-11-28

A generated service takes the organization's layout, in which what a person reads stays apart
from what an agent uses: unit tests sit in each package's `test/`, the check's sub-steps are
agent tasks in the `agent` profile, and `build` writes to `bin/`. The module depends on
`github.com/standards-lab/go-core v0.14.0` and `github.com/standards-lab/go-web-sdk v0.20.0`.

A generated service that ports this release meets go-core v0.13.0's change to
`EventKind.Raise`, which takes a trailing `event.RaiseOptions`; go-core's
[Migrating from v0.12.0](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md#migrating-from-v0120) lists it.

### Changed

- The go-core pin moves to v0.14.0 (from v0.12.0) and the go-web-sdk pin to v0.20.0 (from
  v0.18.0); nothing in the template changes.
- CI's workflow runs `jdx/mise-action` v5.4.0 (from v5.2.10).
- `mise.toml` pins marathon 0.25.0 (from 0.22.0).
- Each package's unit tests move to its `test/` directory: `internal/app/test/` and
  `internal/config/test/`.
- `cmd/server` has no unit test: its config-load failure case, a start with an invalid `APP_*`
  value exiting nonzero with `config load failed:` on stderr, moves to the integration tier.
- The integration harness gains `integration.Run`, which runs the service until it exits and
  returns its stdout, its stderr, and its exit code.
- A person's tasks are `check`, `currency`, `upgrade`, `build`, `integration`, `fmt`, `tidy`, and
  `serve`, every one inline, so a generated copy runs them without executable bits. `check` runs
  `scripts/check.sh` and the step scripts under `scripts/check/`, and `upgrade` runs
  `scripts/upgrade.sh`, both through `bash`.
- `build` writes the service's commands to the git-ignored `bin/`.
- The `agent` profile, `mise.agent.toml`, loaded where `MISE_ENV=agent` is set, holds the agent
  tasks `test`, `vet`, and `lint`, each one step of the check.
- `.claude/settings.json` sets `MISE_ENV=agent`, and `.gitignore` lists `.agent/state/` and
  `mise.local.toml`.

## [v0.16.0] - 2026-11-21

A generated service inherits the organization's development harness: its check runs marathon's
context lints, its suppressions name their linter and reason, and its comments are held to the
five kinds. The module depends on `github.com/standards-lab/go-web-sdk v0.18.0`.

### Changed

- The go-web-sdk pin moves to v0.18.0 (from v0.17.0), which adds `web.NewClient`; nothing in
  the template changes.
- CI's workflow runs `jdx/mise-action` v5.2.10.
- golangci-lint enables `nolintlint`: a `//nolint` directive names the linter it suppresses and
  gives a reason.
- `mise.toml` pins marathon 0.22.0, and `mise run check` ends with `lint-context` and
  `lint-references` in the project and, when it is nested in a git repository, at its top level.
- Comments are held to the five kinds: in-body comments, unexported-identifier docs and
  test-function docs are removed, and their reasoning moves to the package docs (the
  `internal/app` doc covers its layers and graph), the READMEs, and `docs/`.
- The starter README gains the testing reasoning that sat in comments: tests are black-box under
  `testpackage`, and a release is cut only from a main whose integration run has passed.
- The starter README's "Building out the service" walkthrough moves to `docs/building-out.md`,
  content unchanged; the README links to it.
- The generation steps change into the new directory and run `git init`, which the check's
  `lint-references` needs to read the repository's files.

## [v0.15.0] - 2026-11-12

The template moves onto go-core v0.12.0 and go-web-sdk v0.17.0, whose constructors take their
configuration as one trailing options value in place of variadic options: the middleware stack
passes `RequestID` its options, and the reactor docs pass `reactor.New` its `reactor.Options`.
The module depends on `github.com/standards-lab/go-core v0.12.0` and
`github.com/standards-lab/go-web-sdk v0.17.0`.

A generated service that ports this release from v0.14.0 also takes the libraries' own changes
since its previous pins; the [go-core](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md)
and [go-web-sdk](https://github.com/standards-lab/go-web-sdk/blob/main/CHANGELOG.md) CHANGELOGs
list them, with go-core's
[Migrating from v0.11.0](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md#migrating-from-v0110)
and go-web-sdk's
[Migrating from v0.16.0](https://github.com/standards-lab/go-web-sdk/blob/main/CHANGELOG.md#migrating-from-v0160).
Porting meets these:

- `mw.RequestID()` becomes `mw.RequestID(mw.RequestIDOptions{})`; a service that set an ID
  source or a trusted header sets `RequestIDOptions.Source` or `RequestIDOptions.TrustedHeader`
  in place of `WithIDSource` or `WithTrustedHeader`. The zero value keeps the defaults.
- `reactor.New` takes a trailing `reactor.Options`: `reactor.New(src, fn, reactor.Options{})`
  for the defaults. `reactor.CancelWithin` is no longer an option but the duration that sets
  `Options.CancelAfter`, half the drain timeout it is given:
  `reactor.Options{CancelAfter: reactor.CancelWithin(drain)}`.
- `event.NewRecorder` takes a trailing `event.Options`, with `Clock` and `IDs` as its fields in
  place of the `event.Clock` and `event.IDs` options; leave a field nil for its default.
- `web.WriteProblem(w, r, status, title, detail)` is replaced by `Problem.WriteFor`: the
  arguments become `web.Problem` fields, as in
  `web.Problem{Status: status, Title: title, Detail: detail}.WriteFor(w, r)`; an empty title
  still defaults to the status text.

### Changed

- **Breaking:** the go-core pin moves to v0.12.0 (from v0.11.0) and the go-web-sdk pin to
  v0.17.0 (from v0.16.0), with the porting list above.
- `middleware` passes `RequestID` the zero `mw.RequestIDOptions{}`, and the graph tests'
  fixture reactor passes the zero `reactor.Options{}`; neither changes behavior.
- `defineReactors`' doc comment and the starter README describe `reactor.New` over a Source, a
  handler, and a `reactor.Options`, with `reactor.CancelWithin` as the duration that sets
  `Options.CancelAfter`; the README's expiry snippet passes
  `reactor.Options{CancelAfter: reactor.CancelWithin(...)}`.

## [v0.14.0] - 2026-11-11

The template moves onto go-core v0.11.0 and go-web-sdk v0.16.0: the service runs as one
`web.Service` over the root set `App.Roots`, each node's order and group membership are declared
on its Define line, each node is named for its `Nodes` field, and the graph tests read placement
by handle. The module depends on `github.com/standards-lab/go-core v0.11.0` and
`github.com/standards-lab/go-web-sdk v0.16.0`.

A generated service that ports this release from v0.13.0 also takes the libraries' own changes
since its previous pins; the [go-core](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md)
and [go-web-sdk](https://github.com/standards-lab/go-web-sdk/blob/main/CHANGELOG.md) CHANGELOGs
list them, and go-core's
[Migrating from v0.10.0](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md#migrating-from-v0100)
covers the graph a service defines. Porting meets these:

- `App.Run(ctx)` becomes `App.Run(ctx, stderr)`, one `web.Service{Graph, LifecycleConfig,
  Logger, Server, Roots}.Run(ctx, stderr)` call in place of the hand-written Build and lifecycle
  Coordinator; the entrypoint passes its stderr. The "server ready", "server stopped", and
  "service failed" records and the exit codes are unchanged.
- A Build failure is written to stderr as `service failed: <error>`, naming the failing node,
  and nothing is logged; the fallback logger, and the App's configuration and writer fields
  kept only for it, are gone. A test that read the Build failure from the log reads stderr.
- `App.Roots` returns the root set, the server and the reactors group. The config and logger
  are no longer listed roots: the server reaches them by `Use`. `Run` builds the root set plus
  the lifecycle config node.
- `Nodes.Reactors` is a `*graph.Group`, `"reactors"`, defined in `defineReactors`. A reactor
  joins it with `graph.In(n.Reactors)` on its Define line in place of being appended to
  `Nodes.Reactors`, and the server declares `graph.After(n.Reactors)` on its Define line in
  place of `s.After` in its constructor. While the group is empty, a Build reports that `After`
  as its one Drop.
- A `"lifecycle config"` node, `Nodes.LifecycleConfig`, yields the configuration's lifecycle
  block that `web.Service` configures the Coordinator from.
- Each node is named for its `Nodes` field, its words lowercased and spaced, and no comment
  repeats the name; `TestGraph_NodesNamedByTheirFields` checks the rule with go-core's
  `graphtest.CheckNames`. Nodes are renamed or redefined where needed: the configuration and
  the logger's writer are `g.Value` nodes, `"config"` and `"writer"`, defined in `New`, so
  `defineInfrastructure` takes only the graph and the `Nodes`; the readiness is
  `g.Fresh[lifecycle.Readiness]`; and each constructor that reads a node is a `*Nodes` method
  passed as a method value.
- The `AppendReactor` test hook in `internal/app/export_test.go` is removed, and the
  `.golangci.yml` `testpackage` note narrows to a clock or probe hook; the rule's skip of
  `export_test.go` stays for generated services.

### Added

- `App.Roots` and `Nodes.LifecycleConfig`, with `Nodes.Writer` for the logger's writer.
- `internal/app/graph_test.go`: `TestGraph_NodesNamedByTheirFields`;
  `TestGraph_RootsBuildAsRun`, which compares a Build of the root set with a real `Run` by
  handle; and `TestGraph_RootsDropOnlyTheEmptyReactors`, which allows only the server's `After`
  of the empty reactors group as a Drop. Each placement guard prints the System's layer table
  and is shown failing on a fixture.

### Changed

- **Breaking:** the go-core pin moves to v0.11.0 (from v0.10.0) and the go-web-sdk pin to
  v0.16.0 (from v0.15.2), with the porting list above.
- The graph tests read placement by handle through the System (`Has`, `LayerOf`,
  `Dependencies`, `Dropped`) in place of scanning `Layers()` by name.
  `TestGraph_ServerAboveReactor`'s fixture reactor joins the reactors group black-box with
  `graph.In`, and `TestRun_TwicePanics` also observes that the second `Run` builds nothing.
- `internal/app/doc.go`, `cmd/server/doc.go`, both READMEs, and the starter README's reactor
  and infrastructure snippets describe `web.Service`, `App.Roots`, the Define-line
  declarations, the `*Nodes` constructors, the field-name rule, and the graph tests.

### Removed

- The `AppendReactor` test hook in `internal/app/export_test.go`.

## [v0.13.0] - 2026-10-14

The template moves onto go-core v0.10.0, whose readiness checks narrow to started values and
whose `reactor` package gives the reactor layer its primitive. The module depends on
`github.com/standards-lab/go-core v0.10.0` and `github.com/standards-lab/go-web-sdk v0.15.2`.

A generated service that ports this release from v0.12.1 also takes the libraries' own changes
since its previous pins; the [go-core](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md)
and [go-web-sdk](https://github.com/standards-lab/go-web-sdk/blob/main/CHANGELOG.md) CHANGELOGs
list them. Porting meets these:

- A node joins `/readyz` only when its value is a `lifecycle.ReadyStarter`, a `Starter` that
  also implements `Ready`. A value with `Ready` but no `Start` joins no check and drops out of
  `/readyz` silently. Check each node whose readiness the service relies on, and give any such
  value without a `Start` one, making it a `ReadyStarter`.
- A reactor is built on go-core's `reactor` package: a node whose value is a `reactor.Reactor`,
  built by `reactor.New` over `reactor.Every` or `reactor.Wake` with `reactor.CancelWithin`, and
  appended to `Nodes.Reactors`.
- `.golangci.yml` allows `export_test.go` a reactor hook beside a clock or probe hook; the
  service inherits the widened rule.

### Added

- `TestGraph_ServerAboveReactor` pins the server above every reactor: it adds a fixture reactor
  ordered after the router and holds the server alone in the top layer above it. The fixture
  comes through `AppendReactor`, a hook in `internal/app/export_test.go`.

### Changed

- **Breaking:** the go-core pin moves to v0.10.0 (from v0.7.0), the go-web-sdk pin to v0.15.2
  (from v0.15.1), and the CI's `jdx/mise-action` pin to v5.1.2 (from v5.1.1). The composition
  root is unchanged.
- **Breaking** for a service that ports it: go-core v0.8.0 narrows readiness, as the list above
  states. `internal/app/doc.go` and the README, which said any `ReadinessChecker` joined, now
  say a node joins `/readyz` only as a `ReadyStarter`.
- The reactor layer's documentation names go-core's `reactor` package as its primitive.
  `defineReactors`, `internal/app/doc.go`, and the README say so, the README with a snippet; the
  template still defines no reactor.
- golangci-lint's `testpackage` rule lets `export_test.go` export a reactor hook beside a clock
  or probe hook, for `AppendReactor`. A generated service inherits the rule; its exported API is
  unchanged.

## [v0.12.1] - 2026-10-09

### Changed

- The go-core pin moves to v0.7.0 (from v0.6.0) and the go-web-sdk pin to v0.15.1 (from
  v0.15.0). The logger `logging.New` builds writes each record's time in `time.UTC`, whatever
  `time.Local` is. The template returns and emits no other time, and its wiring is unchanged.

## [v0.12.0] - 2026-10-08

The composition root moves onto go-core's dependency graph: each layer file defines its nodes,
`New` describes the graph, and `Run` builds it and hands the System to the lifecycle
Coordinator, which infers each node's part in startup, readiness, monitoring, and shutdown from
its value's methods. The module depends on `github.com/standards-lab/go-core v0.6.0` and
`github.com/standards-lab/go-web-sdk v0.15.0`, and `mise.toml` pins Go 1.27.2.

A generated service that ports this release also takes the libraries' own breaking changes since
its previous pins; the [go-core](https://github.com/standards-lab/go-core/blob/main/CHANGELOG.md)
and [go-web-sdk](https://github.com/standards-lab/go-web-sdk/blob/main/CHANGELOG.md) CHANGELOGs
list them. Porting the composition root meets these:

- The stage table and the layer structs give way to the `Nodes` value and one define function
  per layer file (`defineInfrastructure`, `defineAdmin`, `defineDomain`, `defineReactors`, and
  `defineServer` in the new `server.go`). A service is a node defined in its layer's define
  function, its lifecycle part inferred from its value's methods (`Starter`, `Stopper`,
  `Subsystem`, `ReadinessChecker`, `Monitored`) with no `lifecycle.Add`; a reactor is also a
  Build root, appended to `Nodes.Reactors`.
- `New` describes the graph and cannot fail, so it returns `*App` alone; `Run` builds the graph
  and reports a constructor's error as the service failing; a wiring mistake panics during
  Build.
- `Config` embeds `lifecycle.Config` by value and untagged: `cfg.Config` is the lifecycle block
  the Coordinator takes, `shutdown_timeout` stays a top-level key, and `cfg.ShutdownTimeout` is
  the promoted field. A `Config` composite literal sets the timeout as the promoted key,
  `config.Config{ShutdownTimeout: ...}` (Go 1.27); `go fix` rewrites the nested form.
- `web.RegisterHealth` takes the readiness node's value, a `*lifecycle.Readiness` the
  Coordinator binds after the Build, in place of the Coordinator.
- `lc.Monitor(server.Err())` is dropped: the server's value is inferred `Monitored`, and a
  second registration would watch it twice.
- `/readyz` lists the nodes' checks after `lifecycle` in layer, then definition, order.

### Added

- `App.Graph` and `App.Nodes` publish the graph `New` described and a handle on each node, so a
  caller can `Observe` or `Replace` a node before `Run`.
- A test pins that the server is alone in the top layer of the graph `Run` builds. Startup
  order, readiness held until every check passes, the monitored runtime error, and the reverse
  drain are pinned in go-core's lifecycle tests and go-web-sdk's health and server tests.

### Changed

- **Breaking:** the go-core pin moves to v0.6.0 (from v0.5.0) and the go-web-sdk pin to v0.15.0
  (from v0.14.0); Go moves to 1.27.2.
- **Breaking** for a service that ports it: the composition root is described on go-core's graph,
  as the list above states. The server orders itself after every reactor, so it starts last and
  drains first.
- `internal/config` drops its own shutdown-timeout default and environment read; the embedded
  `lifecycle.Config` applies the 10s default, reads `APP_SHUTDOWN_TIMEOUT`, and rejects a
  non-positive timeout.
- The starter README, the README, and the package comments describe the graph layout in place
  of the stage table.
- golangci-lint's `testpackage` check fails on any white-box test file except `export_test.go`,
  which may only export a clock or probe hook; every test drives the exported API from `<pkg>_test`.
  A generated service inherits the rule.
- The starter README and `internal/app` describe a reactor as any entry point that runs for the
  process lifetime, driven by an occurrence (a subscription, an interval, a wake on demand); it
  often dispatches to a domain service, but need not.

### Removed

- `internal/app/stages.go` and its stage table, and the `Infrastructure`, `Admin`, `Domain`, and
  `Reactors` layer structs with their constructors.

## [v0.11.0] - 2026-09-30

The template moves onto go-web-sdk v0.14.0, whose server timeouts are tight by default. The module
depends on `github.com/standards-lab/go-core v0.5.0` and `github.com/standards-lab/go-web-sdk
v0.14.0`.

### Changed

- `config.json` carries go-web-sdk's new defaults: the read and write timeouts are 30 seconds each,
  down from 1 minute and 15 minutes, and `transfer_rate` is 64 KiB/s. A generated service with a
  route that moves a large body, an upload or a download, sets that route's deadlines through
  `web.Transfer` (`Config.Transfer(limit)`, then `WidenUpload` or `WidenDownload`), and keeps it
  out from under a `middleware.Timeout` shorter than its transfer.

## [v0.10.0] - 2026-09-30

The template moves onto go-core v0.5.0 and go-web-sdk v0.13.0 and adopts their idioms: the
service's logger reaches the server and every mount's error writer, `Recoverer` joins the
middleware stack, and one table names the lifecycle stages. The module depends on
`github.com/standards-lab/go-core v0.5.0` and `github.com/standards-lab/go-web-sdk v0.13.0`.

A generated service that ports this release also takes the libraries' own breaking changes since
its previous pins; the go-web-sdk and go-core CHANGELOGs list them. A service with handlers meets
these:

- `web.NewErrorWriter` takes the logger first, and `ErrorWriter.Log` and `Server.Log` are gone.
- `NewPage` takes a `Paging`, whose `Total` is an `*int`, and `NoTotal` is gone.
- A returned bare `Problem` is sent as is, past the matchers.
- `cursor` is a reserved query parameter.
- `config.Load` refuses an overlay environment value holding `/`, `\`, or `..`.

### Added

- `internal/app/stages.go` holds the stage table, which names the stages every layer file
  registers at: `stageInfrastructure` and `stageRoot`. A test checks that the table ascends. The
  server registers at `stageRoot`, and the starter README's infrastructure example registers at
  `stageInfrastructure`.
- `Recoverer` runs in the middleware stack inside `RequestLogger`, so a handler's panic becomes a
  logged 500 problem that carries the request id.
- The integration suite loads the committed `config.local.json` overlay, which go-core now
  decodes strictly.

### Changed

- **Breaking:** the go-core pin moves to v0.5.0 (from v0.4.0) and the go-web-sdk pin to v0.13.0
  (from v0.8.0). `web.NewServer` takes the service's logger. In every layer, `config.Load`
  rejects a key the `Config` types do not declare and any data after the top-level value.
- **Breaking** for a service that ports it: `routes`, `mountAPI`, and `mountAdmin` take the
  service's logger, the first argument of each route group's `web.NewErrorWriter`.
- `internal/config` drops its empty-prefix guards, since `config.EnvName` returns an empty name
  for an empty prefix. The reads overrides use `config.SetFromEnv` in place of the hand-rolled
  `setIntFromEnv`. The error names and messages are unchanged.
- The package comments of `internal/app`, `internal/config`, and `integration` list their
  exports, and the starter README lists the `build` task.

## [v0.9.0] - 2026-09-15

The template wires go-web-sdk's request-id middleware into the composition root, so a consumer of
go-web-sdk alone still gets a correlation id on every request, ahead of any infrastructure library
that would otherwise supply one derived from a trace. The module still depends on
`github.com/standards-lab/go-core v0.4.0` and `github.com/standards-lab/go-web-sdk v0.8.0`.

### Added

- `RequestID()` runs outermost in the middleware stack, ahead of `RequestLogger`, generating a
  correlation id for every request. The id surfaces in the `X-Request-Id` response header, the
  request logger's record, and any problem document's `request_id` extension member.

## [v0.8.0] - 2026-09-15

The template moves onto go-web-sdk's problem vocabulary: readiness names the problem it reports
when a check fails. The module depends on `github.com/standards-lab/go-core v0.4.0` and
`github.com/standards-lab/go-web-sdk v0.8.0`.

### Changed

- The go-web-sdk pin moves to v0.8.0 (from v0.7.0). `RegisterHealth` takes a `notReady Problem`
  argument, the problem the readiness probe writes when a check fails; the template passes the
  zero value, which keeps the SDK's defaults (type `about:blank`, status 503 with its status
  text as the title, the generic detail, and the `checks` extension member), and the comment at
  the call site marks it as where a generated service names its own problem type.
- The app test asserts the request logger's `url.path` attribute, the name go-web-sdk v0.8.0
  gives it; the earlier `path=` substring matched the new name by coincidence.

## [v0.7.0] - 2026-09-07

The template gains its integration tier, engine-free, over the toolkit the SDKs now ship beside
what it exercises. The module depends on `github.com/standards-lab/go-core v0.4.0` and
`github.com/standards-lab/go-web-sdk v0.7.0`.

### Added

- `integration` — the integration tier: an untagged harness that builds `cmd/server` once per
  run through go-core's `process/processtest`, runs it as a subprocess configured by `APP_*`
  variables on a reserved port with no overlay applied, and observes its liveness probe through
  go-web-sdk's `webtest` (`Main`, `Start`, `Launch`, `Service.Ready`, `Service.Client`); and,
  under the `integration` build tag, the suite asserting the baseline: boot, both probes with
  the `lifecycle` check, the drain to exit 0, and two instances side by side.
- `mise run integration` runs the tagged suite against the built service; `vet` and `lint`
  carry the tag. CI gains `workflow_dispatch` and an `integration` job on merge to main and on
  demand, in both copies of the workflow. The README states the two tiers and the isolated
  compose project a service adopts with its first backing service.

### Changed

- The module builds on go-core v0.4.0 and go-web-sdk v0.7.0 (from v0.3.0 and v0.6.0).

### Fixed

- The root CI workflow points the Go module cache at `template/go.sum`; setup-go looked for
  the module at the repository root, found none, and ran every job without a cache.

## [v0.6.0] - 2026-09-06

The composition root is laid out as one file per layer of the architecture, and the template
gains the administrative layer as shape and the service-owned read policy block. The module
depends on `github.com/standards-lab/go-web-sdk v0.6.0`.

### Added

- `internal/app/admin.go` — the administrative layer: the empty `Admin` composition, `newAdmin`
  taking the config root and the coordinator so the first admin service registers its
  lifecycle stage and takes its switches without a signature change, and `mountAdmin`
  building the empty `/admin` group. The mount serves on the API listener; its isolation is
  the application's decision before the first admin service is mounted, and the starter
  README says so.
- `internal/config`: the `reads` block, `ReadsConfig`, the single source of the page-size
  policy each handler constructor receives as `web.Limits` at the route build point —
  `default_size` 20 and `max_size` 100, overridable as `APP_READS_DEFAULT_SIZE` and
  `APP_READS_MAX_SIZE`, validated to the invariant `web.ParseQuery` panics on. `config.json`
  carries the defaults.

### Changed

- `internal/app` is the whole composition root: `infrastructure.go`, `admin.go`, `domain.go`,
  and `reactors.go` each construct their layer and own their mount, `routes.go` is the list of
  mounts, and `middleware.go` the router-level stack. `New` constructs infrastructure, the
  admin layer, the domain, and the reactors in that order. The package's file list is the
  architecture's layer list.
- The go-web-sdk pin moves to v0.6.0. Nothing the template calls changed in that release; a
  generated service starts with the error-returning handler adapter, `DecodeJSON`, `IfMatch`,
  and the bracket operator grammar in `ParseQuery` available.

### Removed

- The `internal/infrastructure`, `internal/domain`, and `internal/reactors` packages. Each had
  one consumer, and the reactors constructor taking the domain type forced them into one
  package; their doc comments moved onto the layer files' types and constructors.

## [v0.5.0] - 2026-08-28

The template composes on go-web-sdk v0.5.0 and models the API-module convention the reference
service proved: one `/api` group, shipped initialized and empty, with the config root at the
route build point so each handler is handed its policy at the construction site.

### Changed

- `internal/app`: `routes` widens to `routes(dom *domain.Domain, cfg *config.Config)` and its
  body ships the initialized empty `/api` module — an application mounts its domain-service
  route groups into the one group, each handler handed its policy from `cfg` where it is
  constructed. The empty group serves no route; the baseline's behavior is unchanged.
- `internal/domain`: the package doc states the layering — domain services are defined in the
  module's base-layer domain packages and constructed here; the composition root registers and
  composes only.
- The go-web-sdk pin moves to v0.5.0. Nothing the template imports changed in that release;
  the pin is the committed steady state for generated services, which start with `ParseQuery`
  and `ErrorWriter` available.

## [v0.4.0] - 2026-08-24

The composition root now builds on go-core's `process` package, and the suite gains the
configtest convention. A generated service starts with the pre-infrastructure main sequence
imported rather than inlined, and with one package that knows the configuration's required
fields.

### Added

- `internal/config/configtest` — hermetically valid configuration for the suites: `Config`
  returns a finalized root config whose composition performs no I/O. When a subsystem's block
  gains a required field, it is set here once and every consuming test adapts. The app test
  builds its config through it.

### Changed

- `cmd/server` composes its run function on go-core's `process` package: `SignalContext`
  supplies the signal-derived root context and `Fail` the pre-logger failure reporting,
  replacing the inline signal wiring and bare exit literals.
- The end-to-end app test is marked as bound to the baseline's inert infrastructure, naming
  the startup-contract tests that replace it when the first subsystem with a lifecycle
  arrives.
- Pins move to go-core v0.3.0 and go-web-sdk v0.3.1.

## [v0.3.0] - 2026-08-21

Two new composition-root layers, `internal/domain` and `internal/reactors`, sit between
`internal/infrastructure` and `internal/app`; both ship empty, matching the empty `routes()`
build point already in the baseline. The module depends on
`github.com/standards-lab/go-web-sdk v0.3.0`.

### Added

- **`internal/domain`** composes the application's domain services over infrastructure. `New`
  takes no lifecycle coordinator: domain services own no resource and never run, so there's
  nothing to register.
- **`internal/reactors`** composes the application's event-driven entry points — components
  that watch a source of occurrences and dispatch each one to a domain service call, the
  inbound counterpart to a route. `New` takes the coordinator and registers each one on it.

### Changed

- **`internal/app`**: construction order is infrastructure, then domain, then reactors, then
  the router. `routes()` takes `*domain.Domain` in place of `*infrastructure.Infrastructure`;
  `middleware()` keeps taking `*infrastructure.Infrastructure`, since the template's one
  middleware, request logging, is a cross-cutting infrastructure concern, not domain logic.
  `App` drops its `infra` field — nothing on `App` can reach a pool once it's gone — and gains
  `logger`, populated from `infra.Logger` at construction. The `RegisterHealth` call passes the
  coordinator directly, matching go-web-sdk v0.3.0's live-query signature.

## [v0.2.0] - 2026-08-21

The composition root moves into the application layer and the type-keyed registry is deleted:
infrastructure is a struct of concrete fields, lifecycle declarations go directly to go-core's
staged coordinator, and `cmd/server` shrinks to the entrypoint. The module depends on
`github.com/standards-lab/go-core v0.2.0` and `github.com/standards-lab/go-web-sdk v0.2.0`.

### Changed

- **`internal/app`** is the composition root: the `App` structure orchestrates the root
  composition from the package's build points, route registration (`routes.go`) and the
  middleware stack (`middleware.go`). `New(cfg, w)` creates the coordinator, constructs the
  infrastructure, assembles the router from the registered routes and the middleware stack,
  and declares the server as the coordinator's root-stage service — started after every
  infrastructure stage and drained first, replacing the composite shutdown hook — before
  snapshotting the readiness checks.
- **`internal/infrastructure`** constructs the application's services into the concrete
  fields of `Infrastructure`. `New(w, cfg, lc)` registers each service that has a lifecycle
  on the coordinator where it is constructed. A wiring mistake is a compile error at the
  field access instead of a cold-start panic.
- **`cmd/server`** is the entrypoint alone: the signal context, the config load, `app.New`,
  and the exit code. The infrastructure constructor, route registration, and the middleware
  stack moved into `internal`, so a growing service never edits the binary package — and the
  package-main test exception leaves the template with them.
- The server starts only after the infrastructure stages complete; previously the two startup
  hooks ran concurrently.

### Removed

- The type-keyed `infrastructure.Registry`: the `reflect` map, the parameterized `Register`
  and `Get`, its `Service` type, and its ordered start and reverse shutdown, which now belong
  to `lifecycle.Coordinator.Add`. Roles sharing a type are distinct fields; the wrapper-type
  rule existed for the map key and goes with it.

## [v0.1.0] - 2026-08-20

The first release of the web service template: the `template/` subtree module, carried from
go-service-template v0.2.0 and recomposed on the Elemental Architecture layout. The module
depends on `github.com/standards-lab/go-core v0.1.0` and
`github.com/standards-lab/go-web-sdk v0.1.0`, on Go 1.27.

### Added

- **`cmd/server`** — the entrypoint and the three manifests that declare the service's
  composition, one concern per file. `main.go` runs the phase sequence through a testable
  `run(stdout, stderr) int`: signal context, configuration load, infrastructure manifest,
  application assembly, run. `setInfrastructure` constructs and registers every infrastructure
  service in one place, `setMiddleware` declares the router-level stack outermost first
  (`middleware.RequestLogger` in the baseline), and `setRoutes` mounts the domain-service
  modules (none in the baseline; the manifest is the build point).
- **`internal/app`** — the application layer. `New` is the cold start: router assembly from
  the wiring, the `/healthz` and `/readyz` probes on the native mux from the coordinator's
  check plus the registry's, server construction, and lifecycle binding, with no I/O. `Run` is
  the hot start plus shutdown, delegated to go-core's coordinator, with one composite hook
  draining the HTTP server before the infrastructure beneath it closes.
- **`internal/infrastructure`** — the type-keyed registry of infrastructure services.
  `Register` carries a service's handle and lifecycle declaration in one call and `Get`
  retrieves by type (parameterized methods, Go 1.27); one instance per type, with roles
  sharing a type distinguished by defined wrapper types. Startup runs in registration order,
  shutdown in reverse joining every error, and the registered checks feed the readiness probe.
- **`internal/config`** — the layered configuration root: `Config` composes the log and server
  blocks with the service's shutdown timeout under the one `envPrefix` constant, and `Load`
  reads base, environment overlay, and secret files before finalizing.
- **Configuration files** — `config.json` with every knob at its default and the committed
  `config.local.json` overlay (loopback host, debug logging).
- **Developer tooling** — mise tasks wrapping plain Go commands, CI running vet, race tests,
  and lint inside `template/`, and releases cut from this changelog on `template/v*` tags.
- **Generation** — `gonew github.com/standards-lab/go-web-sdk-template/template@latest`
  copies the subtree as a running service; the starter README carries the after-generation
  identity steps.

[Unreleased]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.18.0...HEAD
[v0.18.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.17.0...template/v0.18.0
[v0.17.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.16.0...template/v0.17.0
[v0.16.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.15.0...template/v0.16.0
[v0.15.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.14.0...template/v0.15.0
[v0.14.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.13.0...template/v0.14.0
[v0.13.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.12.1...template/v0.13.0
[v0.12.1]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.12.0...template/v0.12.1
[v0.12.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.11.0...template/v0.12.0
[v0.11.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.10.0...template/v0.11.0
[v0.10.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.9.0...template/v0.10.0
[v0.9.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.8.0...template/v0.9.0
[v0.8.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.7.0...template/v0.8.0
[v0.7.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.6.0...template/v0.7.0
[v0.6.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.5.0...template/v0.6.0
[v0.5.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.4.0...template/v0.5.0
[v0.4.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.3.0...template/v0.4.0
[v0.3.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.2.0...template/v0.3.0
[v0.2.0]: https://github.com/standards-lab/go-web-sdk-template/compare/template/v0.1.0...template/v0.2.0
[v0.1.0]: https://github.com/standards-lab/go-web-sdk-template/releases/tag/template/v0.1.0
