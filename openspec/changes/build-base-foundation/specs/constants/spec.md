## ADDED Requirements

### Requirement: AppConstants defines framework-level timeouts and limits
`AppConstants` SHALL define compile-time constants for network timeout durations, default pagination size, and max retry count. It MUST NOT contain business-domain constants (e.g., API URLs, feature flags).

#### Scenario: Timeout constants are Durations
- **WHEN** `AppConstants.connectTimeout` and `AppConstants.receiveTimeout` are accessed
- **THEN** they return `Duration` values (default: 30 seconds each)

#### Scenario: Pagination defaults are integers
- **WHEN** `AppConstants.defaultPageSize` is accessed
- **THEN** it returns an `int` value (default: 20)

### Requirement: RegexPatterns provides validated regex constants
`RegexPatterns` SHALL expose pre-compiled `RegExp` static fields for common validation patterns: `email`, `phone` (China mainland mobile), `idCard` (China resident ID), and `password`.

#### Scenario: Email pattern matches valid address
- **WHEN** `RegexPatterns.email.hasMatch('user@example.com')` is evaluated
- **THEN** it returns `true`

#### Scenario: Email pattern rejects invalid address
- **WHEN** `RegexPatterns.email.hasMatch('not-an-email')` is evaluated
- **THEN** it returns `false`

#### Scenario: Phone pattern matches valid China mobile
- **WHEN** `RegexPatterns.phone.hasMatch('13812345678')` is evaluated
- **THEN** it returns `true`

#### Scenario: Phone pattern rejects invalid number
- **WHEN** `RegexPatterns.phone.hasMatch('12345')` is evaluated
- **THEN** it returns `false`

#### Scenario: Password pattern enforces complexity
- **WHEN** `RegexPatterns.password.hasMatch('abc12345')` is evaluated
- **THEN** it returns `true` (contains letters and digits, length >= 8)

#### Scenario: Password pattern rejects weak password
- **WHEN** `RegexPatterns.password.hasMatch('12345678')` is evaluated
- **THEN** it returns `false` (no letters)
