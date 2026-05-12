## ADDED Requirements

### Requirement: AppException abstract base
`AppException` SHALL be an abstract class implementing Dart's `Exception` interface, with required `message` field and optional `cause` and `stackTrace` fields.

#### Scenario: Base exception construction
- **WHEN** a concrete subclass is constructed with a message
- **THEN** `message` returns the provided string and `toString()` includes the message

#### Scenario: Exception with cause
- **WHEN** an exception is constructed with a `cause` object
- **THEN** `cause` returns the original exception object

### Requirement: ValidationException for input errors
`ValidationException` SHALL extend `AppException` and be used exclusively for data validation failures. It MUST NOT include a `stackTrace` (validation errors are user-input issues, not program errors).

#### Scenario: Validation failure without stackTrace
- **WHEN** `ValidationException` is constructed
- **THEN** `stackTrace` is `null` and the exception is const-constructible

### Requirement: UnexpectedException for program errors
`UnexpectedException` SHALL extend `AppException` and be used for caught unexpected exceptions. It MUST carry a `stackTrace` to aid debugging.

#### Scenario: Unexpected exception with stack trace
- **WHEN** `UnexpectedException` is constructed with a message and stack trace
- **THEN** `stackTrace` returns the provided `StackTrace` object

#### Scenario: Unexpected exception preserves cause
- **WHEN** `UnexpectedException` is constructed with a `cause`
- **THEN** `cause` returns the original thrown object

### Requirement: AppException is extensible outside package
Upper-layer modules (network, storage, etc.) SHALL be able to define new `AppException` subclasses without modifying this package.

#### Scenario: External subclass creation
- **WHEN** a module outside this package defines `class NetworkException extends AppException`
- **THEN** it compiles and works correctly as a `Result<T>` error carrier
