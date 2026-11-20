---
name: feature-list-java
description: Finding the features of a Java repository for the Feature list step.
---

# Feature list: Java

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- `pom.xml`, `build.gradle(.kts)`, `settings.gradle(.kts)`: modules, packaging (`jar`, `war`, `aar`) and dependencies tell which frameworks below apply.
- Top folders and modules: a module with its own entries holds features; `common`, `core`, `shared`, `api-model` modules are shared.
- Packages under the root package often name the features (`order`, `payment`); `src/test/java` holds tests, `src/main/resources` holds routes and config.
- `main`, `@SpringBootApplication` and Android `Application` start the app; they are not features, go on to the entries.
- No build files and no `main` (a module embedded in a host app): start from the public classes and interfaces the host calls.

## Where features show up
- A feature is a capability, not a class: group the endpoints of one resource or flow; split a controller only when it serves unrelated things.
- Spring MVC / WebFlux: `@RestController`, `@Controller`, `@RequestMapping` and `@GetMapping`-style methods, `RouterFunction` beans.
- Jakarta EE / JAX-RS: `@Path` resources, `@WebServlet` and servlets in `web.xml`, `@WebService`, `@ServerEndpoint`, `@Stateless` facades.
- Other APIs: Micronaut and Quarkus controllers, gRPC `*ImplBase` subclasses, GraphQL `@QueryMapping` / `@MutationMapping`, STOMP `@MessageMapping`.
- Server UI: Vaadin `@Route` views, JSF `*.xhtml` pages with their `@Named` beans, Struts actions in `struts.xml`, JSP or Thymeleaf pages behind a `@Controller`.
- Messaging: `@KafkaListener`, `@RabbitListener`, `@JmsListener`, `@MessageDriven`, `MessageListener` implementations, stream `Consumer` / `Function` beans.
- Jobs: `@Scheduled`, EJB `@Schedule`, Quartz `Job`, Spring Batch `Job` beans, Jakarta Batch `META-INF/batch-jobs/*.xml`, `CommandLineRunner`.
- CLI and desktop: picocli `@Command` classes, `main` with argument dispatch, Swing or JavaFX windows.
- Android: `AndroidManifest.xml` activities, services, receivers, providers, intent filters and deep links; fragments, `res/navigation/*.xml`, `Worker` classes, push message services.
- Library: the public API (exported packages in `module-info.java`, public facades and builders, `META-INF/services` providers); each coherent capability is a feature.

## Project-specific wiring
- Key-to-type maps: `Map<String, Class<?>>`, `switch` on an action or type string, enum-to-handler tables, reflection by class name.
- DI collections: `@Component("key")` beans injected as `Map<String, Handler>` or `List<Strategy>`; each implementation with its own key is a candidate.
- Registrars and plugins: `register(...)` calls, `ServiceLoader`, `AutoConfiguration.imports`, custom annotations scanned at start (`@Handler("x")`).
- Routes outside code: Android navigation graphs, `web.xml`, Camel routes, YAML or JSON route, menu and screen configs.
- Server-driven UI: each screen or block type key the server builds or the client maps to a renderer is a candidate.
- Spring `@Configuration`, Guice and Dagger modules, CDI producers list what exists; read them to find entries, they are not features.
- Each registered item (key, route, command, screen type) is a candidate entry; follow it to its handler class.

## Not a feature
- Helpers, `*Util(s)`, `*Helper`, extensions of framework types, base and abstract classes.
- Entities, DTOs, records, `*Request` / `*Response`, mappers, repositories on their own.
- Generated code: `target/`, `build/`, `generated/`, OpenAPI, protobuf and JAXB output, `R.java`, `BuildConfig`, binding classes.
- DI glue, config properties, security filter chains, interceptors, global exception handlers, analytics and logging wrappers, design-system views and custom widgets.
- Mocks, fakes, stubs, WireMock-style mappings, test doubles.
- Versions and toggle variants of one screen or endpoint (`V1`, `V2`, `/v1`, `/v2`, `*Legacy`, `*New`) are one feature.

## Tests
- App, service or library repository: tests go with the feature they test; never a separate "tests" feature.
- Test-automation repository (JUnit, TestNG, Selenium, REST-assured, Cucumber): the features are what is tested, the suites and flows (`testng.xml` suites, test classes per flow, `*.feature` files).
- There page objects, API clients, shared step definitions, fixtures, drivers, base tests and config are shared, not features.

## Start files
- The controller, resource, listener, job, activity or fragment, or command handler, plus its own service or use case named after it.
- Android: the activity or fragment and its own ViewModel or presenter.
- Test-automation: the test class or `.feature` file of the flow and its own step definitions.
- Never a shared service, repository, base class or config file; skip a file when unsure.
