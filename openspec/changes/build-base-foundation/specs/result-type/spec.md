## ADDED Requirements

### Requirement: Result sealed class definition
`Result<T>` SHALL be a sealed class with exactly two concrete subtypes: `Success<T>` and `Failure<T>`. No additional subtypes SHALL be creatable outside this package.

#### Scenario: Success construction
- **WHEN** `Success(value)` is constructed with a non-null value
- **THEN** `isSuccess` returns `true`, `isFailure` returns `false`, `dataOrNull` returns the value

#### Scenario: Failure construction
- **WHEN** `Failure(exception)` is constructed with an `AppException`
- **THEN** `isFailure` returns `true`, `isSuccess` returns `false`, `errorOrNull` returns the exception

### Requirement: Result fold operation
`Result<T>` SHALL provide a `fold<R>` method that executes `onSuccess` callback for `Success` and `onFailure` callback for `Failure`, returning the callback's result.

#### Scenario: Fold on success
- **WHEN** `fold` is called on a `Success<T>` instance
- **THEN** `onSuccess` is called with the data and `onFailure` is never called

#### Scenario: Fold on failure
- **WHEN** `fold` is called on a `Failure<T>` instance
- **THEN** `onFailure` is called with the exception and `onSuccess` is never called

### Requirement: Result null-safe accessors
`Result<T>` SHALL expose `dataOrNull` and `errorOrNull` getters that return `null` for the non-matching case.

#### Scenario: dataOrNull on failure
- **WHEN** `dataOrNull` is accessed on a `Failure<T>`
- **THEN** it returns `null`

#### Scenario: errorOrNull on success
- **WHEN** `errorOrNull` is accessed on a `Success<T>`
- **THEN** it returns `null`

### Requirement: Result type used for all fallible operations
All package-internal operations that may fail SHALL return `Result<T>` and MUST NOT throw exceptions in their public API.

#### Scenario: Async fallible operation returns Result
- **WHEN** an async operation that may fail is invoked
- **THEN** it returns `Future<Result<T>>` and never propagates uncaught exceptions to the caller

#### Scenario: Unexpected exception wrapping
- **WHEN** an internal operation throws an unexpected exception
- **THEN** it is caught and wrapped in `Failure(UnexpectedException(...))`  with the original stack trace preserved
