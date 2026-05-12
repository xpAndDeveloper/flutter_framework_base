## ADDED Requirements

### Requirement: BaseWidget as StatelessWidget marker
`BaseWidget` SHALL extend `StatelessWidget` and serve as a semantic base class. It SHALL provide a `const` constructor forwarding `key`.

#### Scenario: BaseWidget is const-constructible
- **WHEN** a widget class extends `BaseWidget` with `const Constructor({super.key})`
- **THEN** the widget can be constructed with `const` keyword

### Requirement: BaseStatefulWidget binds to a Controller type
`BaseStatefulWidget<T extends BaseController>` SHALL be a generic `StatefulWidget` that associates a widget with its controller type via the type parameter.

#### Scenario: Type-safe controller association
- **WHEN** `class MyWidget extends BaseStatefulWidget<MyController>`
- **THEN** the associated controller type is statically known as `MyController`

### Requirement: BaseViewModel as ChangeNotifier base
`BaseViewModel` SHALL extend `ChangeNotifier` and provide a `disposed` guard that prevents `notifyListeners()` from being called after `dispose()`.

#### Scenario: notifyListeners safe after dispose
- **WHEN** `dispose()` is called on a `BaseViewModel` subclass and then `notifyListeners()` is called internally
- **THEN** no exception is thrown and no listeners are notified

#### Scenario: ViewModel notifies before dispose
- **WHEN** `notifyListeners()` is called before `dispose()`
- **THEN** all registered listeners are invoked
