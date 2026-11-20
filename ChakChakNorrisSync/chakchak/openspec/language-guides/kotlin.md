---
name: feature-list-kotlin
description: Finding the features of a Kotlin repository for the Feature list step.
---

# Feature list: Kotlin

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- `settings.gradle(.kts)` or `pom.xml` lists the modules: `:app`, `:feature:*`, `:server`, `:api` lead to features; `:core:*`, `:common`, `:shared`, `buildSrc`, `build-logic` are shared code or build glue.
- Plugins in `build.gradle(.kts)` and `gradle/libs.versions.toml` tell the kind: `com.android.application`/`library`, `org.springframework.boot`, `io.ktor`, `kotlin("multiplatform")`.
- Then the top packages under `src/main/kotlin` and `src/main/java`: `feature`, `ui`, `screen`, `presentation`, `api`, `controller`, `routes`, `handler`, `command`.
- Kotlin Multiplatform: features live in `commonMain`; `androidMain`, `iosMain`, `jvmMain` hold platform parts of the same feature.
- No app entry and no build files (an SDK module inside a host app): start from the public API the host calls: public facade classes and `object`s, `init`/`start`/`open*` functions, public screens and callbacks. Closed imports you cannot open are not features.

## Android entries
- `AndroidManifest.xml`: each `<activity>`, `<service>`, `<receiver>`, `<provider>` and deep-link `<intent-filter>`; the launcher activity first.
- Views: `Activity`, `Fragment`, `DialogFragment`, `BottomSheetDialogFragment` with their `res/layout/*.xml`.
- Compose: screen-level `@Composable` functions (`XxxScreen`, `XxxRoute` taking a ViewModel or screen state); small composables and `@Preview` are not entries.
- Navigation: destinations in `res/navigation/*.xml`, `NavHost { composable(...) }` and `navigation(...)` blocks, `@Serializable` route objects; each destination is a candidate.
- Background and system surfaces: `Worker`/`CoroutineWorker`, push messaging service subclasses, foreground `Service`s, app widgets (`AppWidgetProvider`, Glance), `TileService`, shortcuts.

## Server entries
- Spring MVC/WebFlux: `@RestController`/`@Controller` with `@GetMapping`/`@PostMapping`/`@RequestMapping` methods, `coRouter { }`/`router { }` beans, GraphQL `@QueryMapping`/`@MutationMapping`.
- Spring async: `@KafkaListener`, `@RabbitListener`, `@JmsListener`, `@Scheduled`, `@EventListener` methods.
- Ktor: `routing { get/post/route(...) }` blocks and `Route.xxxRoutes()` extension functions, often one file per resource; `fun Application.module()` and `install(...)` are glue.
- Other JVM entries: `fun main` of a tool, CLI commands (`CliktCommand`, `@Command`), gRPC `*ImplBase`/`*CoroutineImplBase` implementations, Micronaut/Quarkus `@Controller`/`@Path` classes, websocket handlers.

## Project wiring
- Key-to-type maps: `mapOf("profile" to ProfileFragment::class)`, `when (key) { "x" -> XScreen() }`, enums or sealed `Screen`/`Destination`/`Route` classes that list screens.
- Registrars: `register(...)`, `registerHandler(...)`, `addRoute(...)` calls, plugin lists, `ServiceLoader` and `META-INF/services` files.
- DI: Hilt/Dagger `@IntoMap`/`@IntoSet` with `@StringKey`/`@ClassKey`, Koin `module { }` with `viewModel { }`/`factory { }` entries, Spring beans injected as `List<Handler>` or `Map<String, Handler>`.
- Server-driven UI: a factory that turns a type string from the server into a screen, block or action handler.
- Each registered item is a candidate entry: follow it to its screen or handler; the registry itself is glue.

## Not a feature
- Helpers and utils, `*Ext.kt`/`*Extensions.kt`, `Base*`/`Abstract*` classes.
- Models and DTOs: plain `data class` holders, `*Dto`, `*Entity`, `*Request`/`*Response`, mappers, Room and JPA entities.
- Generated code: `build/`, `generated/`, `R`, `BuildConfig`, `*_Factory`, `*_Impl`, `Hilt_*`, `Dagger*`, protobuf, OpenAPI and GraphQL client output.
- DI and app glue: `@Module`/`@Component`, Koin modules, the `Application` subclass, `@SpringBootApplication` and `@Configuration` classes, nav graph hosts.
- Infrastructure: network and database setup, interceptors, filters, security config, `@ControllerAdvice`, analytics, logging and crash-report wrappers.
- Design system: theme, colors, typography, shared composables and custom views in `designsystem`, `uikit`, `core-ui`, `ui/theme`.
- Mocks, fakes, stubs and test fixtures.
- Versions, flavors and toggle variants of one screen (`V1`/`V2`, `New*`/`Legacy*`, `src/<flavor>` copies, flag-gated twins) are one feature.

## Tests
- App repository: `src/test` and `src/androidTest` go with the feature they test; they are never a feature of their own.
- Test-automation repository (Espresso, UI Automator, Appium, Compose UI tests, REST Assured or Ktor-client API tests, JUnit/Kotest/TestNG suites): the features are what is tested: suites, test classes, flows and scenarios grouped by the product area they check.
- There page and screen objects (`*Page`, `*Screen`), API clients, steps, test data, fixtures and base test classes are shared, not features.

## Start files
- The screen (Activity, Fragment, screen composable), endpoint (controller, route file, listener) or command handler, plus its own logic: the ViewModel, presenter, use case or service named after it.
- Never a shared service, a repository used by several screens, a base class, a DI module or a nav graph.
- One feature is one user or caller goal; it may span a few screens or the endpoints of one resource. Unrelated endpoints in one controller are separate features.
