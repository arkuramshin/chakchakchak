---
name: feature-list-go
description: Finding the features of a Go repository for the Feature list step.
---

# Feature list: Go

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- `go.work` and every `go.mod`: each module is a unit; its requires tell the kind (gin, echo, chi, grpc, cobra, kafka, nats, cron).
- `Makefile`, `Dockerfile`, `.goreleaser.yml`: which binaries ship and what they start.
- `cmd/<name>/main.go` and any `package main`: each binary is a product; read `main` to see what it runs (server, CLI, worker).
- Then top folders (`internal/`, `pkg/`, `api/`, `proto/`, `handler/`, `service/`, `worker/`), then the entries below.
- No `package main` and no `go.mod` in scope: a library or an embedded module; features are the exported types and functions a caller uses, per package.

## Entries
- net/http: `mux.HandleFunc("GET /path", ...)`, `http.Handle(...)`, types with `ServeHTTP`.
- gin, echo, fiber: `r.GET/POST(...)`, `r.Group("/users")`, `app.Get(...)`; one route group per resource is usually one feature.
- chi, gorilla/mux: `r.Route(...)`, `r.Mount(...)`, `r.HandleFunc(...).Methods(...)`.
- gRPC: services in `*.proto`; the struct embedding `Unimplemented<Name>Server` passed to `Register<Name>Server(...)`.
- GraphQL: gqlgen `*.resolvers.go` methods; each query or mutation group is a candidate.
- CLI: cobra `&cobra.Command{Use: ..., RunE: ...}` and `AddCommand(...)`; urfave/cli `Commands`; plain `flag` with `switch os.Args[1]`.
- Workers and consumers: `Subscribe("topic", h)`, consumer-group handlers, queue poll loops, cron `AddFunc(...)`, goroutine loops started from `main`; each topic or job is a candidate.
- Serverless: `lambda.Start(h)`, `functions.HTTP("name", h)`.

## Project wiring
- String-keyed maps: `map[string]Handler{...}`, `map[string]func(...)`, `map[string]reflect.Type`; each key is a candidate entry.
- Registrars: `Register("name", x)` called from `init()`, enabled by blank imports `_ ".../plugins/x"`; each registered item is a candidate.
- DI: wire (`wire.Build`, `wire.NewSet`), fx (`fx.Module`, `fx.Provide`, `fx.Invoke`), dig; follow them to the handlers they mount; the glue is not a feature.
- Route tables: `routes.go`, `RegisterRoutes(r)` or `Routes()` per package; read them to list endpoints.
- Dispatch by string: a `switch` on an action, type or message name, or handler names in YAML/JSON config; each case is a candidate.

## Not a feature
- `util`, `common`, `helpers`, `errors`, config loaders, base interfaces.
- Middleware and wrappers: auth, logging, recovery, CORS, metrics, tracing, retries.
- Models, DTOs, `types.go`, DB structs, migrations, stores and clients shared by several features.
- Generated code: `*.pb.go`, `*_grpc.pb.go`, `*.pb.gw.go`, `generated.go`, `wire_gen.go`, `*_string.go`, any file with `// Code generated ... DO NOT EDIT.`
- Mocks and fakes: `mock_*.go`, `mocks/`, `fake*`, `testutil/`, `testdata/`.
- DI glue, `main.go` wiring, `vendor/`, `third_party/`.
- Versions and toggle variants of one endpoint or command (`v1`, `v2`) are one feature.

## Tests
- App repository: `*_test.go` goes with the feature it tests; it is never a feature itself.
- Test-automation repository (API or e2e suites, `testify/suite`, godog `*.feature`): features are the tested flows and suites; API clients, page objects, fixtures and helpers are shared.

## Start files
- The handler, resolver, command or consumer file plus the service file only it uses.
- gRPC: the server implementation file, never the generated stub.
- CLI: the command file holding its `RunE`.
- Never a shared service, store, client or middleware.
