## ADDED Requirements

### Requirement: AppLogger abstract interface
`AppLogger` SHALL be an abstract class defining four log-level methods: `debug`, `info`, `warning`, and `error`. Each method SHALL accept a required `message` and optional named `error` and `stackTrace` parameters.

#### Scenario: Interface defines all log levels
- **WHEN** a class implements `AppLogger`
- **THEN** it must provide implementations for `debug`, `info`, `warning`, and `error`

### Requirement: ConsoleLogger default implementation
A `ConsoleLogger` class SHALL implement `AppLogger` using `dart:developer`'s `log()` function (not `print()`), tagging output with log level names.

#### Scenario: ConsoleLogger outputs to developer log
- **WHEN** `ConsoleLogger().info('hello')` is called
- **THEN** it writes to `dart:developer` log stream with name `'INFO'`

#### Scenario: ConsoleLogger includes error and stack trace
- **WHEN** `ConsoleLogger().error('msg', error: e, stackTrace: st)` is called
- **THEN** the error object and stack trace are passed to the `log()` call

### Requirement: Logger implementation is injected, not global
`AppLogger` implementations SHALL NOT be registered as global singletons within this package. Callers are responsible for providing a logger instance.

#### Scenario: No implicit global logger
- **WHEN** the package is imported
- **THEN** no global `AppLogger` instance is created or accessible as a static field in this package
