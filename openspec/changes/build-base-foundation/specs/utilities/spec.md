## ADDED Requirements

### Requirement: Debouncer delays and coalesces rapid calls
`Debouncer` SHALL accept a `Duration delay` and expose a `call(VoidCallback action)` method. Rapid successive calls within the delay window SHALL cancel the previous pending action and restart the timer.

#### Scenario: Single call executes after delay
- **WHEN** `debouncer.call(action)` is called once
- **THEN** `action` executes after the delay elapses

#### Scenario: Rapid calls coalesced to last
- **WHEN** `debouncer.call(action)` is called three times within the delay window
- **THEN** only the last action executes (after the final call's delay elapses)

#### Scenario: Debouncer cancel prevents execution
- **WHEN** `debouncer.call(action)` is called and then `cancel()` is called before delay elapses
- **THEN** `action` is never executed

#### Scenario: Debouncer dispose cleans up timer
- **WHEN** `dispose()` is called on a `Debouncer` with a pending action
- **THEN** the pending timer is cancelled and the action does not execute

### Requirement: Throttle limits execution rate
`Throttle` SHALL accept a `Duration interval` and expose a `call(VoidCallback action)` method. At most one action SHALL execute per interval window.

#### Scenario: First call executes immediately
- **WHEN** `throttle.call(action)` is called for the first time
- **THEN** `action` executes immediately

#### Scenario: Calls within interval are ignored
- **WHEN** `throttle.call(action)` is called twice within the interval
- **THEN** only the first call's action executes

#### Scenario: Call after interval executes
- **WHEN** `throttle.call(action)` is called, interval elapses, then called again
- **THEN** the second action executes

### Requirement: EventBus typed event dispatch
`EventBus` SHALL allow emitting events of any type and subscribing to a specific type `T` via `on<T>()` returning `Stream<T>`.

#### Scenario: Subscriber receives matching event
- **WHEN** `eventBus.emit(MyEvent())` is called and a listener subscribes via `on<MyEvent>()`
- **THEN** the listener receives the `MyEvent` instance

#### Scenario: Subscriber does not receive unrelated events
- **WHEN** `eventBus.emit(OtherEvent())` is called
- **THEN** a `on<MyEvent>()` subscriber does NOT receive the event

#### Scenario: Multiple subscribers receive same event
- **WHEN** two listeners subscribe to `on<MyEvent>()` and `emit(MyEvent())` is called
- **THEN** both listeners receive the event

### Requirement: EventBus dispose closes stream
`EventBus` SHALL provide a `dispose()` method that closes the underlying `StreamController`, causing all active `on<T>()` streams to complete.

#### Scenario: Streams complete after dispose
- **WHEN** `eventBus.dispose()` is called
- **THEN** streams returned by `on<T>()` receive a done event
