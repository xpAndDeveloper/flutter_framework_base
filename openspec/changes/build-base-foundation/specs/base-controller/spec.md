## ADDED Requirements

### Requirement: BaseController manages StreamSubscription lifecycle
`BaseController` SHALL maintain an internal list of `StreamSubscription` objects. Calling `dispose()` SHALL cancel all registered subscriptions and clear the list.

#### Scenario: Subscriptions cancelled on dispose
- **WHEN** `addSubscription(sub)` is called and then `dispose()` is called
- **THEN** the subscription's `cancel()` is invoked and the internal list is empty

#### Scenario: Multiple subscriptions all cancelled
- **WHEN** three subscriptions are added and `dispose()` is called
- **THEN** all three subscriptions are cancelled

### Requirement: BaseController tracks disposed state
`BaseController` SHALL expose a `disposed` boolean getter that returns `true` after `dispose()` has been called.

#### Scenario: Disposed state before dispose
- **WHEN** a new `BaseController` is created
- **THEN** `disposed` returns `false`

#### Scenario: Disposed state after dispose
- **WHEN** `dispose()` is called
- **THEN** `disposed` returns `true`

### Requirement: dispose is mustCallSuper
`dispose()` SHALL be annotated with `@mustCallSuper` so that subclass overrides are required to call `super.dispose()`.

#### Scenario: Subclass override calls super
- **WHEN** a subclass overrides `dispose()` without calling `super.dispose()`
- **THEN** the analyzer reports a warning or error

### Requirement: BaseController is pure Dart
`BaseController` SHALL NOT extend or mix in any Flutter SDK class (e.g., `ChangeNotifier`, `Listenable`). It SHALL only use `dart:async`.

#### Scenario: No Flutter dependency in base controller
- **WHEN** `base_controller.dart` is imported in a pure Dart environment
- **THEN** it compiles without requiring Flutter SDK
