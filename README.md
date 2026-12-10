# go-web-sdk-template

The web service template of the `go-elemental` standard. A generated service starts as a minimal
runnable web service on [go-core](https://github.com/standards-lab/go-core) and
[go-web-sdk](https://github.com/standards-lab/go-web-sdk), carrying:

- layered configuration: a base file, environment overlays, secret layers, and environment
  variables, in fixed precedence;
- the cold/hot start lifecycle: described as go-core's dependency graph with no I/O, built and
  run by go-web-sdk's `web.Service` under go-core's lifecycle coordinator, and drained in
  reverse layer order on shutdown;
- liveness and readiness probes on `/healthz` and `/readyz`, fed by the lifecycle coordinator
  and the services' named checks;
- the composition root as one file per architecture layer (infrastructure, admin, domain,
  reactors), each defining its layer's nodes and owning its mount, with the server, the list of
  mounts, and the middleware stack (request id, request logging, panic recovery) beside them;
- graph tests that check each node is named for its `Nodes` field and that the server is alone
  in the top layer, with a reactor joining the reactors group below it.

New services are generated from it:

```sh
# install the gonew command if needed
go install golang.org/x/tools/cmd/gonew@latest

# generate a new web service
gonew github.com/standards-lab/go-web-sdk-template/template@latest example.com/newsvc

# the check's lint-references reads the repository's files through git
cd newsvc && git init
```

[`gonew`](https://pkg.go.dev/golang.org/x/tools/cmd/gonew) copies the module and rewrites its
path; the copy is a running service from the first build. The module lives under `template/` —
that subtree is exactly what a generated service receives, and everything above it (the
template's own planning context, changelog, and tooling) stays behind by construction. Versions
are the `template/v*` tags; `@latest` follows the newest.

[`template/README.md`](template/README.md) is the starter README every generated service
receives. It documents running, configuring, and building out the service.

## Standard

`go-web-sdk-template` is the web service template of
[Go Elemental](https://github.com/standards-lab/architecture/blob/main/standards/go-elemental/README.md), the
minimal-dependency Go standard. This README and each package's `doc.go` document the
repository. The repository-level principles below enhance the standard's:

- The template module depends on `go-core` and `go-web-sdk` at pinned releases, and nothing
  else. The template is engine-free: no data engine is declared and no provider is imported; a
  generated service chooses its providers in its own composition root.
- Everything in the module survives the `gonew` path rewrite. The module path is the only
  identity, and the generated copy runs from the first build.
- The template stays minimal and stable: it scaffolds the baseline architecture, and the SDKs
  carry the bulk of development change. A generated service keeps pace by updating its
  `go-core` and `go-web-sdk` versions. Service integrations stay out; the infrastructure
  libraries define them, and the organization's reference architecture documents how they are
  integrated.

## Repository layout

`template/` is the module a generated service copies, and development happens inside it. The
root above it maintains the template: `context/` holds the capability map and the notes for
planned work, this README documents it, `CHANGELOG.md` sources the `template/v*` release notes,
and the CI workflow runs the checks inside `template/`. The template's `.gitignore`, CI
workflow, and `.claude/settings.json` are separate copies of the root ones; a change to either
copy is applied to the other in the same commit.

A file added under `template/` keeps to generation's three constraints: it sits inside the
subtree, survives the `gonew` path rewrite, and leaves the starter README's identity steps
complete.

## Development

```sh
cd template
mise trust && mise install
mise run check
```

`template/mise.toml` pins marathon's tools and carries the person's tasks: `check` (the one
read-only check CI runs, `bash scripts/check.sh`, which runs the step scripts under
`template/scripts/check/`, then lint-context and lint-references in `template/` and at the
repository root), `currency` (`bash scripts/currency.sh report`, what trails its latest),
`upgrade` (`bash scripts/currency.sh upgrade`, which moves every trailing pin but one `HOLDS`
holds, the action pins of `template/.github/` and the root's `.github/` included), `build` (into
the git-ignored `bin/`), and the plain-command wrappers. `template/mise.agent.toml`, the `agent` profile, adds
`test`, `vet`, and `lint`, each one step of the check; mise loads it where `MISE_ENV=agent` is
set, and both `.claude/settings.json` files set it. Every task is inline, so a generated copy
runs them without the executable bits `gonew` drops. `template/README.md` lists them.

## License

[Apache License 2.0](LICENSE).
