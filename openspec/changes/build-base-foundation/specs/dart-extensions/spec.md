## ADDED Requirements

### Requirement: StringExt blank detection
`StringExt` SHALL provide `isBlank` (true if empty or whitespace-only) and `isNotBlank` getters on `String`.

#### Scenario: Empty string is blank
- **WHEN** `''.isBlank` is evaluated
- **THEN** it returns `true`

#### Scenario: Whitespace-only string is blank
- **WHEN** `'   '.isBlank` is evaluated
- **THEN** it returns `true`

#### Scenario: Non-whitespace string is not blank
- **WHEN** `'hello'.isNotBlank` is evaluated
- **THEN** it returns `true`

### Requirement: StringExt format validation
`StringExt` SHALL provide `isEmail` and `isPhone` getters using `RegexPatterns` from this package.

#### Scenario: Valid email recognized
- **WHEN** `'user@example.com'.isEmail` is evaluated
- **THEN** it returns `true`

#### Scenario: Invalid email rejected
- **WHEN** `'not-an-email'.isEmail` is evaluated
- **THEN** it returns `false`

### Requirement: StringExt safe numeric parsing
`StringExt` SHALL provide `toIntOrNull()` and `toDoubleOrNull()` that return `null` instead of throwing on parse failure.

#### Scenario: Valid integer string
- **WHEN** `'42'.toIntOrNull()` is called
- **THEN** it returns `42`

#### Scenario: Non-numeric string returns null
- **WHEN** `'abc'.toIntOrNull()` is called
- **THEN** it returns `null`

### Requirement: StringExt truncation
`StringExt` SHALL provide `truncate(int maxLength, {String ellipsis = '...'})` that shortens strings exceeding `maxLength` by appending the ellipsis.

#### Scenario: String within max length unchanged
- **WHEN** `'hi'.truncate(10)` is called
- **THEN** it returns `'hi'`

#### Scenario: String exceeding max length truncated
- **WHEN** `'hello world'.truncate(5)` is called
- **THEN** it returns `'hello...'`

### Requirement: ListExt null-safe accessors
`ListExt<T>` SHALL provide `firstOrNull` and `lastOrNull` getters that return `null` on empty lists.

#### Scenario: firstOrNull on empty list
- **WHEN** `<int>[].firstOrNull` is accessed
- **THEN** it returns `null`

### Requirement: ListExt groupBy and distinctBy
`ListExt<T>` SHALL provide `groupBy<K>` returning `Map<K, List<T>>` and `distinctBy<K>` returning a deduplicated list by key.

#### Scenario: groupBy groups by key
- **WHEN** `[1, 2, 3, 4].groupBy((e) => e.isEven)` is called
- **THEN** it returns `{false: [1,3], true: [2,4]}`

#### Scenario: distinctBy removes duplicates by key
- **WHEN** `[{id:1}, {id:1}, {id:2}].distinctBy((e) => e['id'])` is called
- **THEN** the result has two elements (first occurrence of each id retained)

### Requirement: DateTimeExt day comparison
`DateTimeExt` SHALL provide `isToday`, `isYesterday`, `isTomorrow` getters and `isSameDay(DateTime other)` method.

#### Scenario: isSameDay for equal dates
- **WHEN** `DateTime(2024,1,1).isSameDay(DateTime(2024,1,1,23,59))` is called
- **THEN** it returns `true`

#### Scenario: isSameDay for different dates
- **WHEN** `DateTime(2024,1,1).isSameDay(DateTime(2024,1,2))` is called
- **THEN** it returns `false`

### Requirement: DateTimeExt display formatting
`DateTimeExt` SHALL provide `toDisplayString()` returning `yyyy-MM-dd` format and `toTimeString()` returning `HH:mm` format.

#### Scenario: toDisplayString format
- **WHEN** `DateTime(2024, 3, 5).toDisplayString()` is called
- **THEN** it returns `'2024-03-05'`

#### Scenario: toTimeString format
- **WHEN** `DateTime(2024, 1, 1, 9, 5).toTimeString()` is called
- **THEN** it returns `'09:05'`
