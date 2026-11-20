---
name: feature-list-python
description: Finding the features of a Python repository for the Feature list step.
---

# Feature list: Python

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- Manifests: `pyproject.toml`, `setup.py`, `setup.cfg`, `requirements*.txt`, `Pipfile`, `manage.py`, `Procfile`, `docker-compose.yml`, `serverless.yml`, `pytest.ini`, `tox.ini`.
- Declared entries: `[project.scripts]`, `console_scripts`, `[project.entry-points]`, `__main__.py`, `if __name__ == "__main__":`, `Procfile` lines (`web:`, `worker:`, `beat:`).
- Top folders: `src/<pkg>/`, package roots, `apps/`, `services/`, `dags/`, `tests/`; in a monorepo every folder with its own `pyproject.toml` or `setup.py` is a separate root.
- Then open the entries and follow what they register.

## Where features are
- Django: `ROOT_URLCONF` → `urls.py` (`path`, `re_path`, `include`) → views; DRF `router.register(...)` ViewSets; Channels `routing.py` consumers; `management/commands/*.py`; `admin.py` only with custom actions or views.
- Flask: `@app.route`, `@bp.route`, `Blueprint` + `register_blueprint`, `add_url_rule` with `MethodView`, `@app.cli.command`.
- FastAPI / Starlette: `APIRouter` + `include_router`, `@router.get/post/put/delete`, `@app.websocket`; same idea for aiohttp, Tornado, Sanic, Falcon, Pyramid route tables.
- GraphQL and RPC: Graphene, Strawberry, Ariadne queries and mutations; gRPC servicer classes; JSON-RPC methods.
- CLI: Click `@click.command` / `@group.command`, Typer `@app.command`, `argparse` `add_subparsers` + `set_defaults(func=...)`, Fire.
- Workers: Celery `@shared_task` / `@app.task` and `beat_schedule`, RQ, Dramatiq `@actor`, Huey, APScheduler `add_job`, message consumers, Scrapy spiders.
- Data pipelines: Airflow DAGs, Prefect flows, Dagster jobs and assets, Luigi tasks, notebooks run as steps; a feature is one pipeline or flow, not one step.
- Serverless: `handler(event, context)` functions named in `serverless.yml` or `template.yaml`.
- Apps and bots: Streamlit `pages/*.py`, Dash callbacks, Gradio apps, Qt/Tk windows, chat-bot command and message handlers.
- Library or embedded module with no entry: the public API in the top `__init__.py` and `__all__`; each coherent capability (a client, a parser, an exporter) is a feature; `_private` modules are not entries.
- One feature per capability, not per endpoint: list/get/create/update/delete routes of one resource are one feature.
- A Django app, blueprint or router module is a hint, not a rule: split it when it holds unrelated actions.

## Project wiring
- String-to-code maps: `HANDLERS = {"key": Handler}`, `COMMANDS`, `REGISTRY`, `getattr(obj, f"handle_{name}")`, `importlib.import_module(...)`, `send_task("name")`.
- Registrars: `@register("x")`, `@registry.add`, `__init_subclass__` or metaclass collecting subclasses, `subscribe("event", handler)`.
- Plugins: `entry_points(group=...)`, pluggy `@hookimpl`, `INSTALLED_APPS` and `AppConfig.ready()`, dotted paths in settings (`"pkg.mod.Class"`).
- Server-driven screens: handlers that return a layout, form or widget schema chosen by data; each screen or schema type is a candidate.
- Each registered item is a candidate entry: follow the key to its class or function and check what it does.
- DI containers (`dependency_injector`, `injector`), FastAPI `Depends` providers and app factories are glue; what they wire may be a feature.

## Not a feature
- `utils/`, `helpers/`, `common/`, base classes, mixins, decorators, middleware, exceptions, `settings.py`, `config/`, `constants.py`.
- Models and schemas: Django and SQLAlchemy models, Pydantic models, DRF serializers, dataclasses, TypedDicts, migrations, `alembic/versions/`.
- Generated code: `*_pb2.py`, `*_pb2_grpc.py`, generated API clients, files headed "generated" or "do not edit".
- Mocks, fakes, stubs, `*.pyi`, factories, test data.
- Glue: `create_app`, `wsgi.py`, `asgi.py`, Celery app setup, `__init__.py` re-exports.
- Logging, metrics, tracing and analytics wrappers; shared templates, template tags, form widgets and UI components.
- `v1`/`v2` of one endpoint, flag variants and legacy copies of one flow are one feature.

## Tests
- App repository: `tests/` and `test_*.py` go with the feature they test; never a feature of their own.
- Test-automation repository (only tests plus pytest, Robot Framework `*.robot`, Playwright, Selenium, behave or pytest-bdd `*.feature`): the features are what is tested, one per suite, flow or business area.
- There, page objects, API clients, `conftest.py` fixtures, Robot resource files, keyword libraries and helpers are shared, not features.

## Start files
- The view, router, command, task, DAG or test module of that feature, plus logic modules only it uses.
- Never a shared service, base class, model, serializer, client, fixture file or `__init__.py`.
- Prefer files and folders whose names match the feature.
